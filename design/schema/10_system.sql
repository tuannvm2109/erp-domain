-- =============================================================================
-- 10_system.sql — Thông báo & bảng tin, Trợ lý AI, Hạ tầng & bảo mật, Kết nối bên ngoài
-- Vùng: communication, ai-assistant, platform, integrations
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS comm;
CREATE SCHEMA IF NOT EXISTS ai;
CREATE SCHEMA IF NOT EXISTS platform;
CREATE SCHEMA IF NOT EXISTS integration;

-- ---------------- Thông báo & bảng tin ----------------

-- Thông báo trong hệ thống (QT-01: chỉ trong web, sau này app điện thoại).
CREATE TABLE comm.notification (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    recipient_id  bigint NOT NULL REFERENCES core.employee(id),
    event_type    text NOT NULL,           -- 'task.assigned', 'approval.pending', 'alert.red', 'ai.budget_80'...
    title         text NOT NULL,
    body          text,
    link_path     text,                    -- đường dẫn mở đối tượng
    entity_type   text,
    entity_id     bigint,
    created_at    timestamptz NOT NULL DEFAULT now(),
    read_at       timestamptz
);
CREATE INDEX notification_unread_idx ON comm.notification (recipient_id, created_at DESC) WHERE read_at IS NULL;

-- Bảng tin (QT-02): Nhân sự và BGĐ đăng; không bình luận.
CREATE TABLE comm.announcement (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title         text NOT NULL,
    body          text NOT NULL,
    is_pinned     boolean NOT NULL DEFAULT false,
    author_id     bigint NOT NULL REFERENCES core.employee(id),
    published_at  timestamptz NOT NULL DEFAULT now(),
    updated_at    timestamptz,
    deleted_at    timestamptz
);

-- ---------------- Trợ lý AI ----------------

-- Nhật ký câu hỏi (QT-06): chỉ BGĐ xem. Kèm token/chi phí để tính ngân sách AI.
CREATE TABLE ai.query_log (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    asked_by       bigint NOT NULL REFERENCES core.employee(id),
    question       text NOT NULL,
    mode           text NOT NULL CHECK (mode IN ('simple', 'professional')),
    feature        text NOT NULL DEFAULT 'chat' CHECK (feature IN ('chat', 'advice', 'draft', 'daily_summary')),
    asked_at       timestamptz NOT NULL DEFAULT now(),
    model          text,
    input_tokens   int,
    output_tokens  int,
    cost_vnd       numeric(14,2),
    outcome        text CHECK (outcome IN ('answered', 'blocked_permission', 'blocked_budget', 'error'))
);
CREATE INDEX ai_query_month_idx ON ai.query_log (asked_at);

-- Ngân sách AI theo tháng (platform QT-01, QT-02, QT-07): trần 10.000.000đ, BGĐ duyệt mở thêm.
CREATE TABLE ai.monthly_budget (
    month          date PRIMARY KEY CHECK (extract(day FROM month) = 1),
    base_cap_vnd   numeric(14,2) NOT NULL DEFAULT 10000000,
    alerts_sent    int[] NOT NULL DEFAULT '{}'   -- các mức đã báo: {80,90,95,100}
);

CREATE TABLE ai.budget_extension (
    id           bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    month        date NOT NULL REFERENCES ai.monthly_budget(month),
    amount_vnd   numeric(14,2) NOT NULL CHECK (amount_vnd > 0),
    reason       text,
    approved_by  bigint NOT NULL REFERENCES core.employee(id),
    approved_at  timestamptz NOT NULL DEFAULT now()
);

-- Bản nháp AI soạn (F-25): chưa có giá trị cho tới khi người phụ trách xem lại (QT-08).
CREATE TABLE ai.draft (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    draft_type     text NOT NULL CHECK (draft_type IN ('monthly_report', 'budget_plan', 'wallet_reconciliation')),
    brand_id       bigint REFERENCES core.brand(id),
    period_month   date,
    content        jsonb NOT NULL,
    owner_id       bigint NOT NULL REFERENCES core.employee(id),
    status         text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'reviewed', 'discarded')),
    reviewed_at    timestamptz,
    created_at     timestamptz NOT NULL DEFAULT now()
);

-- ---------------- Hạ tầng & bảo mật ----------------

-- Kho mật khẩu shop (F-29). Mật khẩu mã hoá ở tầng ứng dụng (khoá nằm ngoài DB).
CREATE TABLE platform.shop_credential (
    id                  bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shop_id             bigint NOT NULL REFERENCES core.shop(id),
    label               text NOT NULL DEFAULT 'seller_center',
    username            text NOT NULL,
    password_encrypted  bytea NOT NULL,
    notes_encrypted     bytea,
    updated_by          bigint NOT NULL REFERENCES core.employee(id),
    updated_at          timestamptz NOT NULL DEFAULT now(),
    UNIQUE (shop_id, label)
);

-- Mỗi lần xem / đổi mật khẩu (QT-05, QT-06).
CREATE TABLE platform.credential_access_log (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    credential_id  bigint NOT NULL REFERENCES platform.shop_credential(id),
    employee_id    bigint NOT NULL REFERENCES core.employee(id),
    action         text NOT NULL CHECK (action IN ('view', 'create', 'update')),
    occurred_at    timestamptz NOT NULL DEFAULT now()
);

-- Sao lưu hằng đêm, giữ 30 bản (QT-04).
CREATE TABLE platform.backup_run (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    started_at    timestamptz NOT NULL DEFAULT now(),
    finished_at   timestamptz,
    status        text NOT NULL CHECK (status IN ('running', 'succeeded', 'failed')),
    location      text,
    size_bytes    bigint,
    error_message text,
    deleted_at    timestamptz             -- bản cũ hơn 30 ngày bị xoá
);

-- ---------------- Kết nối bên ngoài ----------------

-- Nhóm Zalo nhận tóm tắt sáng theo brand (integrations QT-05, F-09).
CREATE TABLE integration.zalo_target (
    id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand_id   bigint REFERENCES core.brand(id),
    chat_id    text NOT NULL,              -- chat_id của nhóm/người trong Zalo Bot API
    label      text NOT NULL,
    is_active  boolean NOT NULL DEFAULT true
);

-- Hộp thư đi: mọi tin/file gửi ra ngoài (Zalo, DingTalk). Lỗi thì báo người phụ trách triển khai.
CREATE TABLE integration.outbound_message (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    channel       text NOT NULL CHECK (channel IN ('zalo_bot', 'dingtalk')),
    target        text NOT NULL,           -- chat_id / thư mục DingTalk
    purpose       text NOT NULL,           -- 'daily_summary', 'monthly_upload'
    payload       jsonb NOT NULL,          -- nội dung tin hoặc file_url + loại file
    status        text NOT NULL DEFAULT 'queued' CHECK (status IN ('queued', 'sent', 'failed')),
    attempts      int NOT NULL DEFAULT 0,
    last_error    text,
    created_at    timestamptz NOT NULL DEFAULT now(),
    sent_at       timestamptz
);

-- Gửi file tháng lên DingTalk khi báo cáo tháng chốt (QT-02): 3 loại file.
CREATE TABLE integration.dingtalk_monthly_upload (
    month                date NOT NULL CHECK (extract(day FROM month) = 1),
    file_kind            text NOT NULL CHECK (file_kind IN ('sales_report', 'ads_reconciliation', 'facebook_invoice')),
    file_url             text,
    outbound_message_id  bigint REFERENCES integration.outbound_message(id),
    PRIMARY KEY (month, file_kind)
);
