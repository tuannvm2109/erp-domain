-- =============================================================================
-- 07_ads.sql — Quảng cáo (advertising QT-01..QT-06)
-- Số liệu chi phí nằm ở raw.ads_*; schema này giữ cấu hình, ngân sách, cảnh báo, gợi ý.
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS ads;

-- Tài khoản quảng cáo. Mỗi brand có thể có tài khoản riêng → mọi chi phí thuộc brand đó (QT-02).
CREATE TABLE ads.ad_account (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    platform      text NOT NULL CHECK (platform IN ('shopee_ads', 'tiktok_gmv_max', 'tiktok_ads', 'meta', 'google')),
    external_id   text NOT NULL,
    name          text NOT NULL,
    brand_id      bigint REFERENCES core.brand(id),   -- null = tài khoản chung, gán theo tên chiến dịch
    shop_id       bigint REFERENCES core.shop(id),
    is_active     boolean NOT NULL DEFAULT true,
    UNIQUE (platform, external_id)
);

ALTER TABLE raw.sync_run       ADD CONSTRAINT sync_run_ad_account_fk   FOREIGN KEY (ad_account_id) REFERENCES ads.ad_account(id);
ALTER TABLE raw.ads_daily      ADD CONSTRAINT ads_daily_account_fk     FOREIGN KEY (ad_account_id) REFERENCES ads.ad_account(id);
ALTER TABLE raw.ads_hourly     ADD CONSTRAINT ads_hourly_account_fk    FOREIGN KEY (ad_account_id) REFERENCES ads.ad_account(id);
ALTER TABLE raw.ads_creative_daily ADD CONSTRAINT ads_creative_account_fk FOREIGN KEY (ad_account_id) REFERENCES ads.ad_account(id);

-- Gán brand cho chiến dịch: tự động theo tên (ANKER_...) hoặc nhân viên Vận hành gán tay
-- khi chiến dịch vào mục "chưa gán brand" (QT-02).
CREATE TABLE ads.campaign_brand (
    ad_account_id  bigint NOT NULL REFERENCES ads.ad_account(id),
    campaign_id    text NOT NULL,
    brand_id       bigint NOT NULL REFERENCES core.brand(id),
    method         text NOT NULL CHECK (method IN ('account', 'name_rule', 'manual')),
    assigned_by    bigint REFERENCES core.employee(id),
    assigned_at    timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (ad_account_id, campaign_id)
);

-- Ngân sách quảng cáo đã duyệt theo brand × nền tảng × tháng (QT-04, QT-05).
CREATE TABLE ads.budget (
    id                   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    month                date NOT NULL CHECK (extract(day FROM month) = 1),
    brand_id             bigint NOT NULL REFERENCES core.brand(id),
    platform             text NOT NULL,
    approved_amount      numeric(18,2) NOT NULL,
    approval_request_id  bigint REFERENCES approval.request(id),
    created_at           timestamptz NOT NULL DEFAULT now(),
    UNIQUE (month, brand_id, platform)
);

-- Yêu cầu vượt ngân sách: dù 1 triệu cũng đi luồng tiền (QT-04). Lưu lịch sử thay đổi.
CREATE TABLE ads.budget_change (
    id                   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    budget_id            bigint NOT NULL REFERENCES ads.budget(id),
    from_amount          numeric(18,2) NOT NULL,
    to_amount            numeric(18,2) NOT NULL,
    reason               text NOT NULL,
    requested_by         bigint NOT NULL REFERENCES core.employee(id),
    approval_request_id  bigint REFERENCES approval.request(id),
    status               text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected', 'withdrawn', 'expired')),
    applied_at           timestamptz,
    created_at           timestamptz NOT NULL DEFAULT now()
);

-- Trần chi/ngày cho Agent AI Facebook Ads, do TP Marketing đặt; phải nằm trong ngân sách đã duyệt (QT-05).
CREATE TABLE ads.agent_daily_cap (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand_id    bigint NOT NULL REFERENCES core.brand(id),
    ad_account_id bigint REFERENCES ads.ad_account(id),
    daily_cap   numeric(18,2) NOT NULL,
    valid_from  date NOT NULL,
    set_by      bigint NOT NULL REFERENCES core.employee(id),
    set_at      timestamptz NOT NULL DEFAULT now()
);

-- Ngưỡng cảnh báo ads theo giờ (QT-03): tuỳ chỉnh, không mặc định cố định.
CREATE TABLE ads.hourly_threshold (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand_id    bigint REFERENCES core.brand(id),
    shop_id     bigint REFERENCES core.shop(id),
    metric      text NOT NULL CHECK (metric IN ('cost_today', 'roas_today', 'cost_per_order_today')),
    operator    text NOT NULL CHECK (operator IN ('>', '<')),
    value       numeric(18,4) NOT NULL,
    is_active   boolean NOT NULL DEFAULT true,
    updated_by  bigint NOT NULL REFERENCES core.employee(id),
    updated_at  timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE ads.hourly_alert (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    threshold_id   bigint NOT NULL REFERENCES ads.hourly_threshold(id),
    triggered_at   timestamptz NOT NULL DEFAULT now(),
    metric_value   numeric(18,4) NOT NULL,
    recipients     bigint[] NOT NULL,       -- NV Vận hành của brand + người chạy ads; CC TP Marketing
    message        text NOT NULL
);

-- Chế độ gợi ý GMV Max theo brand: tự động / duyệt tay (QT-06). Người chạy ads của brand bật/tắt.
CREATE TABLE ads.gmv_max_mode (
    brand_id    bigint PRIMARY KEY REFERENCES core.brand(id),
    mode        text NOT NULL DEFAULT 'manual' CHECK (mode IN ('auto', 'manual')),
    set_by      bigint NOT NULL REFERENCES core.employee(id),
    set_at      timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE ads.gmv_max_suggestion (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand_id       bigint NOT NULL REFERENCES core.brand(id),
    ad_account_id  bigint NOT NULL REFERENCES ads.ad_account(id),
    campaign_id    text NOT NULL,
    creative_id    text NOT NULL,
    action         text NOT NULL CHECK (action IN ('remove', 'keep')),
    reason         text NOT NULL,            -- "3 ngày không ra đơn"
    status         text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'applied', 'dismissed', 'failed')),
    mode_at_time   text NOT NULL CHECK (mode_at_time IN ('auto', 'manual')),
    decided_by     bigint REFERENCES core.employee(id),
    decided_at     timestamptz,
    created_at     timestamptz NOT NULL DEFAULT now()
);
