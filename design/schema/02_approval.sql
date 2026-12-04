-- =============================================================================
-- 02_approval.sql — Cơ chế duyệt dùng chung (vùng Duyệt QT-01..QT-10)
-- Xem design/approval-engine.md.
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS approval;

-- Loại giấy tờ cần duyệt và luồng mặc định.
--   flow_kind = 'free'  : người gửi chọn người duyệt từng cấp, hệ thống gợi ý (QT-01, QT-09)
--   flow_kind = 'money' : người gửi chọn 1 người duyệt đầu, sau đó cố định KTT → CFO → CEO (QT-02)
CREATE TABLE approval.request_type (
    code                text PRIMARY KEY,      -- POST, MEDIA, AD_BUDGET_INCREASE, LEAVE, LATE_EARLY, OVERTIME,
                                               -- BUSINESS_TRIP, MISSED_CHECKIN, MARKETING_PLAN, GIFT_SLIP,
                                               -- PAYMENT, ADVANCE, WAREHOUSE_OUT, ...
    name                text NOT NULL,
    owning_module       text NOT NULL,         -- 'content', 'ads', 'hr', 'finance', ...
    flow_kind           text NOT NULL CHECK (flow_kind IN ('free', 'money')),
    first_approver_rule text NOT NULL DEFAULT 'requester_choice'
                        CHECK (first_approver_rule IN ('requester_choice', 'direct_manager', 'department_head', 'none')),
    due_days            int NOT NULL DEFAULT 15,  -- QT-06; sửa theo loại được
    self_approvable     boolean NOT NULL DEFAULT false,  -- bài viết, media, ads: quản lý cấp quyền tự duyệt
    form_schema         jsonb,                 -- biểu mẫu (chép từ DingTalk sau): danh sách trường
    is_active           boolean NOT NULL DEFAULT true
);

-- Các bước cố định của một loại (VD money: KTT → CFO → CEO; đơn từ: quản lý trực tiếp → HR).
CREATE TABLE approval.request_type_fixed_step (
    request_type_code  text NOT NULL REFERENCES approval.request_type(code),
    step_order         int NOT NULL,           -- thứ tự sau bước người gửi chọn
    approver_kind      text NOT NULL CHECK (approver_kind IN ('role', 'direct_manager', 'department_head')),
    approver_role      text,                   -- với kind='role': CHIEF_ACCOUNTANT, CFO, CEO, HR...
    PRIMARY KEY (request_type_code, step_order)
);

-- Đơn duyệt. subject_* trỏ tới đối tượng nghiệp vụ (bài viết, yêu cầu ngân sách, đơn từ...).
-- Tình trạng (chuyên gia chốt 2026-12-04): Nháp → Chờ duyệt → Bị trả về → Đã duyệt/Bị từ chối/Đã rút/Tự huỷ.
CREATE TABLE approval.request (
    id                 bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    request_type_code  text NOT NULL REFERENCES approval.request_type(code),
    subject_type       text,                   -- 'content.brief', 'ads.budget_change', 'hr.hr_request', ...
    subject_id         bigint,
    title              text NOT NULL,
    requester_id       bigint NOT NULL REFERENCES core.employee(id),
    requester_department_id bigint NOT NULL REFERENCES core.department(id),
    amount             numeric(18,2),          -- việc liên quan tới tiền
    form_data          jsonb NOT NULL DEFAULT '{}',
    status             text NOT NULL DEFAULT 'draft'
                       CHECK (status IN ('draft', 'pending', 'returned', 'approved', 'rejected', 'withdrawn', 'expired')),
    current_step_id    bigint,                 -- bước đang giữ đơn (pending) hoặc null
    submitted_at       timestamptz,
    due_at             timestamptz,            -- submitted_at + due_days (QT-06)
    expiry_warned_at   timestamptz,            -- đã báo trước 3 ngày
    closed_at          timestamptz,
    confidentiality    access.confidentiality NOT NULL DEFAULT 'department',
    created_at         timestamptz NOT NULL DEFAULT now(),
    updated_at         timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX approval_request_subject_idx ON approval.request (subject_type, subject_id);
CREATE INDEX approval_request_open_idx ON approval.request (status, due_at) WHERE status IN ('pending', 'returned');

-- Bước duyệt. Mỗi lần trình lại sau khi bị trả về tạo "lượt" (round) mới cho bước đó, không ghi đè.
CREATE TABLE approval.step (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    request_id     bigint NOT NULL REFERENCES approval.request(id),
    step_no        int NOT NULL,               -- 1, 2, 3...
    round          int NOT NULL DEFAULT 1,
    approver_id    bigint NOT NULL REFERENCES core.employee(id),
    is_fixed       boolean NOT NULL DEFAULT false,  -- bước cố định của luồng tiền: không đổi người
    status         text NOT NULL DEFAULT 'waiting'
                   CHECK (status IN ('waiting', 'pending', 'approved', 'returned', 'rejected', 'superseded')),
    acted_by       bigint REFERENCES core.employee(id),  -- khác approver_id khi được uỷ quyền
    acted_at       timestamptz,
    auto_approved  boolean NOT NULL DEFAULT false,  -- người gửi có quyền tự duyệt
    comment        text,
    UNIQUE (request_id, step_no, round)
);

ALTER TABLE approval.request
    ADD CONSTRAINT request_current_step_fk FOREIGN KEY (current_step_id) REFERENCES approval.step(id);

-- Người được CC (QT-08).
CREATE TABLE approval.cc (
    request_id   bigint NOT NULL REFERENCES approval.request(id),
    employee_id  bigint NOT NULL REFERENCES core.employee(id),
    added_by     bigint NOT NULL REFERENCES core.employee(id),
    added_at     timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (request_id, employee_id)
);

-- Nhật ký mọi hành động trên đơn: gửi, duyệt, trả về, từ chối, rút, nhắc, bình luận, tự huỷ (QT-03..QT-07).
CREATE TABLE approval.action (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    request_id  bigint NOT NULL REFERENCES approval.request(id),
    step_id     bigint REFERENCES approval.step(id),
    actor_id    bigint REFERENCES core.employee(id),    -- null = hệ thống (tự huỷ)
    action      text NOT NULL CHECK (action IN (
                    'submit', 'resubmit', 'approve', 'return', 'reject', 'withdraw',
                    'remind', 'comment', 'expire', 'edit')),
    comment     text,
    data_before jsonb,                                   -- khi sửa số tiền lúc bị trả về (Thu chi QT-03)
    data_after  jsonb,
    created_at  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX approval_action_request_idx ON approval.action (request_id, created_at);

-- Uỷ quyền (QT-05): chỉ lên cấp cao hơn; không áp dụng loại tiền.
CREATE TABLE approval.delegation (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    delegator_id  bigint NOT NULL REFERENCES core.employee(id),
    delegate_id   bigint NOT NULL REFERENCES core.employee(id),
    starts_at     timestamptz NOT NULL,
    ends_at       timestamptz NOT NULL,
    reason        text,
    created_at    timestamptz NOT NULL DEFAULT now(),
    revoked_at    timestamptz,
    CHECK (ends_at > starts_at),
    CHECK (delegator_id <> delegate_id)
);
