-- =============================================================================
-- 06_sales.sql — Chỉ số, cảnh báo, target, dự báo do ERP tự tính (reporting QT-00..QT-21)
-- Xem design/metrics.md. Toàn bộ bảng ở đây được job tính lại được từ raw → có thể xoá và tính lại.
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS sales;

-- Lịch ngày sale (QT-03). Sinh tự động ngày đôi ±1, cho phép thêm/bớt tay.
CREATE TABLE sales.sale_calendar (
    calendar_date  date PRIMARY KEY,
    reason         text NOT NULL,          -- '12.12', '12.12 -1', 'thêm tay: Tết'
    is_manual      boolean NOT NULL DEFAULT false
);

-- Bộ ngưỡng cảnh báo có phiên bản, ngày hiệu lực (QT-16). Chỉ Dev và TP Vận hành sửa.
CREATE TABLE sales.threshold_set (
    id              bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    version_label   text NOT NULL,          -- 'v2026-10-05'
    effective_from  date NOT NULL,
    platform        text,                   -- null = dùng chung mọi sàn (QT-14: TikTok tạm dùng chung)
    params          jsonb NOT NULL,         -- {"R1":{"yellow":-0.20,"red":-0.35}, ..., "materiality_daily_gmv":10000000}
    created_by      bigint NOT NULL REFERENCES core.employee(id),
    created_at      timestamptz NOT NULL DEFAULT now(),
    UNIQUE NULLS NOT DISTINCT (effective_from, platform)
);

-- Chỉ số đã chuẩn hoá theo shop × ngày (từ raw.shop_daily + raw.ads_daily + raw.shop_daily_subchannel + đơn).
CREATE TABLE sales.shop_daily_metric (
    shop_id               bigint NOT NULL REFERENCES core.shop(id),
    metric_date           date NOT NULL,
    gmv                   numeric(18,2),
    nmv_estimated         numeric(18,2),   -- NMV bản 1 (metrics.md), số gần đúng
    nmv_final             numeric(18,2),   -- chỉ khi mọi đơn của ngày đã hoàn tất
    orders                int,
    buyers                int,
    visitors              int,
    page_views            int,
    units_sold            int,
    add_to_cart_visitors  int,
    conversion_rate       numeric(9,6),    -- orders / visitors
    aov                   numeric(18,2),   -- gmv / orders
    add_to_cart_rate      numeric(9,6),
    ads_cost              numeric(18,2),
    ads_gmv               numeric(18,2),
    roas                  numeric(12,4),
    ads_gmv_share         numeric(9,6),
    gmv_by_subchannel     jsonb,           -- {"product_card":..,"live":..,"video":..,"affiliate":..,"other":..}
    data_quality          text NOT NULL DEFAULT 'ok'
                          CHECK (data_quality IN ('ok', 'incomplete', 'stale', 'no_data', 'suspicious')),
    data_quality_notes    jsonb,
    has_manual_data       boolean NOT NULL DEFAULT false,  -- ghi chú "nhập tay"
    computed_at           timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, metric_date)
);

-- Cảnh báo (Alert). Mã: <yyyymmdd>-<SHOPCODE>-<RULE>. Giai đoạn đầu chỉ hiển thị (QT-17):
-- các cột handling_* để dành cho giai đoạn sau.
CREATE TABLE sales.alert (
    id                        bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    alert_code                text NOT NULL UNIQUE,
    report_date               date NOT NULL,
    shop_id                   bigint NOT NULL REFERENCES core.shop(id),
    rule_code                 text NOT NULL CHECK (rule_code IN ('R1','R2','R3','R4','R5','R6','R7','R8','R9','R10','DATA')),
    subchannel                text,             -- với R8
    kind                      text NOT NULL CHECK (kind IN ('incident', 'structural')),
    level                     text NOT NULL CHECK (level IN ('red', 'yellow', 'check', 'info')),
    escalated_from_yellow     boolean NOT NULL DEFAULT false,  -- QT-07 Vàng 2 ngày → Đỏ
    downgraded_reason         text,             -- 'post_sale', 'stale', 'below_materiality'...
    metric_value              numeric(18,4),
    baseline_value            numeric(18,4),
    delta_pct                 numeric(9,4),
    message                   text NOT NULL,
    suggested_action          text,
    handler_kind              text NOT NULL CHECK (handler_kind IN ('shop_owner', 'performance_marketing', 'subchannel_head')),
    handler_employee_id       bigint REFERENCES core.employee(id),
    cc_employee_ids           bigint[],
    due_at                    timestamptz NOT NULL,   -- 12:00 ngày báo cáo (incident) / thứ Hai tuần sau (structural)
    estimated_impact_per_day  numeric(18,2),
    threshold_set_id          bigint NOT NULL REFERENCES sales.threshold_set(id),
    merged_rule_codes         text[],           -- R1+R2 gộp
    handling_status           text CHECK (handling_status IN ('open', 'acknowledged', 'resolved')),  -- giai đoạn sau
    handling_note             text,
    created_at                timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX alert_date_idx ON sales.alert (report_date, level);

-- Target tháng theo brand và theo shop, cả GMV và NMV (QT-19). TP Vận hành nhập.
CREATE TABLE sales.monthly_target (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    month       date NOT NULL CHECK (extract(day FROM month) = 1),  -- ngày 1 của tháng
    brand_id    bigint NOT NULL REFERENCES core.brand(id),
    shop_id     bigint REFERENCES core.shop(id),                    -- null = target cả brand
    gmv_target  numeric(18,2),
    nmv_target  numeric(18,2),
    entered_by  bigint NOT NULL REFERENCES core.employee(id),
    entered_at  timestamptz NOT NULL DEFAULT now(),
    UNIQUE NULLS NOT DISTINCT (month, brand_id, shop_id)
);

-- Dự báo doanh số tháng (QT-18), lưu từng ngày tính để xem lịch sử.
CREATE TABLE sales.monthly_forecast (
    as_of_date  date NOT NULL,
    month       date NOT NULL,
    brand_id    bigint REFERENCES core.brand(id),
    shop_id     bigint REFERENCES core.shop(id),
    method      text NOT NULL CHECK (method IN ('run_rate', 'linear_trend')),
    gmv_forecast numeric(18,2) NOT NULL,
    computed_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE NULLS NOT DISTINCT (as_of_date, month, brand_id, shop_id, method)
);

-- Bản tin hằng ngày (tóm tắt điều hành + nội dung đã gửi Zalo F-09).
CREATE TABLE sales.daily_brief (
    report_date   date PRIMARY KEY,
    summary       jsonb NOT NULL,          -- số liệu tổng, đếm cảnh báo, việc hôm nay...
    generated_at  timestamptz NOT NULL DEFAULT now()
);

-- Báo cáo tháng đã chốt (gửi DingTalk khi chốt — integrations QT-02).
CREATE TABLE sales.monthly_report (
    month        date PRIMARY KEY,
    status       text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'closed')),
    file_url     text,
    closed_by    bigint REFERENCES core.employee(id),
    closed_at    timestamptz
);
