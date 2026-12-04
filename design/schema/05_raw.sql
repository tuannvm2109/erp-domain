-- =============================================================================
-- 05_raw.sql — Kho dữ liệu thô (hợp đồng với công cụ lấy dữ liệu)
-- Vùng: marketplace-data QT-01..QT-03, advertising QT-01, integrations QT-03, reporting QT-00
--
-- Nguyên tắc (xem design/data-contract.md):
--  * Công cụ lấy dữ liệu CHỈ ghi vào schema raw. ERP CHỈ đọc raw và tự tính mọi chỉ số (reporting QT-00).
--  * Mọi bảng có khoá tự nhiên → công cụ upsert (ghi đè bản cũ) theo khoá; không sinh bản trùng.
--  * Cột source cho biết số đến từ đâu: api / scrape / manual_import. Số nhập tay được thay bằng số chuẩn sau.
--  * Tiền: VND, numeric(18,2). Ngày theo giờ Việt Nam (Asia/Ho_Chi_Minh).
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS raw;

-- Mỗi lần chạy đồng bộ của 1 dataset cho 1 shop / 1 tài khoản / 1 nguồn.
-- Trạng thái: Đang đồng bộ, Thành công, Đang thử lại, Lỗi đồng bộ (marketplace-data mục 4, QT-02).
CREATE TABLE raw.sync_run (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source_system  text NOT NULL CHECK (source_system IN ('shopee', 'tiktok_shop', 'lazada', 'meta_ads', 'google_ads',
                                                          'tiktok_ads', 'seven_seas', 'dingtalk')),
    dataset        text NOT NULL,      -- 'orders', 'shop_daily', 'ads_daily', 'ads_hourly', 'inventory', ...
    shop_id        bigint REFERENCES core.shop(id),
    ad_account_id  bigint,             -- FK tới ads.ad_account (thêm ở 07_ads.sql)
    target_date    date,               -- ngày dữ liệu (VD 02/12 khi chạy 07:30 ngày 03/12)
    trigger        text NOT NULL CHECK (trigger IN ('schedule', 'manual_button', 'retry', 'backfill')),
    triggered_by   bigint REFERENCES core.employee(id),
    attempt        int NOT NULL DEFAULT 1,     -- tối đa 3 lần thử lại, mỗi 30 phút (setting)
    status         text NOT NULL CHECK (status IN ('running', 'succeeded', 'retrying', 'failed')),
    started_at     timestamptz NOT NULL DEFAULT now(),
    finished_at    timestamptz,
    rows_written   int,
    error_message  text
);
CREATE INDEX sync_run_latest_idx ON raw.sync_run (shop_id, dataset, started_at DESC);

-- Lô nhập tay từ file Excel tải từ sàn khi đồng bộ lỗi (marketplace-data QT-02).
CREATE TABLE raw.manual_import_batch (
    id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shop_id          bigint REFERENCES core.shop(id),   -- null với dữ liệu không theo shop (B2B, ads Facebook)
    dataset          text NOT NULL,
    data_date_from   date NOT NULL,
    data_date_to     date NOT NULL,
    file_url         text NOT NULL,
    uploaded_by      bigint NOT NULL REFERENCES core.employee(id),
    uploaded_at      timestamptz NOT NULL DEFAULT now(),
    rows_imported    int,
    status           text NOT NULL DEFAULT 'imported' CHECK (status IN ('imported', 'reconciled', 'discarded')),
    reconciled_by    bigint REFERENCES core.employee(id),   -- bước "thống nhất dữ liệu"
    reconciled_at    timestamptz
);

-- ---------------------------------------------------------------------------
-- Sàn TMĐT
-- ---------------------------------------------------------------------------

-- Đơn hàng. Đơn thay đổi sau khi đặt (huỷ, hoàn) → công cụ upsert theo (shop_id, platform_order_id).
CREATE TABLE raw.marketplace_order (
    shop_id              bigint NOT NULL REFERENCES core.shop(id),
    platform_order_id    text NOT NULL,
    ordered_at           timestamptz NOT NULL,
    paid_at              timestamptz,
    completed_at         timestamptz,      -- đơn hoàn tất, ngừng điều chỉnh → NMV chốt
    order_status         text NOT NULL,    -- trạng thái gốc của sàn
    status_group         text NOT NULL CHECK (status_group IN ('pending', 'shipping', 'delivered', 'completed',
                                                                'cancelled', 'returned')),
    gmv                  numeric(18,2) NOT NULL,   -- tổng tiền hàng theo sàn
    buyer_paid           numeric(18,2),
    seller_voucher       numeric(18,2),
    platform_voucher     numeric(18,2),
    shipping_fee_seller  numeric(18,2),
    platform_fees        numeric(18,2),    -- phí cố định, phí dịch vụ, phí thanh toán (gộp)
    affiliate_commission numeric(18,2),
    refund_amount        numeric(18,2),
    escrow_amount        numeric(18,2),    -- tiền sàn trả về ví (khi có qua API)
    attributed_subchannel text CHECK (attributed_subchannel IN ('product_card', 'live', 'video', 'affiliate', 'other')),
    source               text NOT NULL CHECK (source IN ('api', 'scrape', 'manual_import')),
    manual_import_batch_id bigint REFERENCES raw.manual_import_batch(id),
    sync_run_id          bigint REFERENCES raw.sync_run(id),
    payload              jsonb,            -- bản gốc sàn trả về (để tính lại khi đổi công thức)
    updated_at           timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, platform_order_id)
);
CREATE INDEX marketplace_order_date_idx ON raw.marketplace_order (shop_id, ordered_at);

CREATE TABLE raw.marketplace_order_item (
    shop_id            bigint NOT NULL,
    platform_order_id  text NOT NULL,
    line_no            int NOT NULL,
    platform_item_id   text,
    platform_sku       text,
    product_name       text,
    quantity           int NOT NULL,
    unit_price         numeric(18,2),
    line_gmv           numeric(18,2),
    PRIMARY KEY (shop_id, platform_order_id, line_no),
    FOREIGN KEY (shop_id, platform_order_id) REFERENCES raw.marketplace_order (shop_id, platform_order_id)
);

-- Chỉ số tổng hợp theo ngày của shop (lấy từ báo cáo sàn, vì khách vào/thêm giỏ không tính được từ đơn).
-- Đây là nguồn chính cho cảnh báo R1, R2, R7, R9 và bảng chỉ số.
CREATE TABLE raw.shop_daily (
    shop_id              bigint NOT NULL REFERENCES core.shop(id),
    metric_date          date NOT NULL,
    gmv                  numeric(18,2),
    orders               int,
    buyers               int,
    visitors             int,
    page_views           int,
    units_sold           int,
    add_to_cart_visitors int,
    cancelled_gmv        numeric(18,2),
    returned_gmv         numeric(18,2),
    source               text NOT NULL CHECK (source IN ('api', 'scrape', 'manual_import')),
    manual_import_batch_id bigint REFERENCES raw.manual_import_batch(id),
    sync_run_id          bigint REFERENCES raw.sync_run(id),
    payload              jsonb,
    updated_at           timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, metric_date)
);

-- GMV theo kênh con trong ngày: giỏ hàng, Live, Video, Affiliate, khác (R8, tỉ trọng kênh).
CREATE TABLE raw.shop_daily_subchannel (
    shop_id      bigint NOT NULL REFERENCES core.shop(id),
    metric_date  date NOT NULL,
    subchannel   text NOT NULL CHECK (subchannel IN ('product_card', 'live', 'video', 'affiliate', 'other')),
    gmv          numeric(18,2),
    orders       int,
    source       text NOT NULL CHECK (source IN ('api', 'scrape', 'manual_import')),
    updated_at   timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, metric_date, subchannel)
);

-- Số trong ngày theo giờ (trang "Hiểu shop mỗi ngày" phần hôm nay — reporting QT-20).
CREATE TABLE raw.shop_hourly (
    shop_id     bigint NOT NULL REFERENCES core.shop(id),
    hour_start  timestamptz NOT NULL,
    gmv         numeric(18,2),
    orders      int,
    visitors    int,
    updated_at  timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, hour_start)
);

-- Hiệu quả từng buổi Live / từng Video (TikTok có API; Shopee có thể chưa).
CREATE TABLE raw.content_performance_daily (
    shop_id       bigint NOT NULL REFERENCES core.shop(id),
    content_type  text NOT NULL CHECK (content_type IN ('live', 'video')),
    content_id    text NOT NULL,
    metric_date   date NOT NULL,
    title         text,
    creator       text,                 -- KOC / host
    views         int,
    gmv           numeric(18,2),
    orders        int,
    updated_at    timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, content_type, content_id, metric_date)
);

-- Sản phẩm trên sàn ↔ SKU chung.
CREATE TABLE raw.marketplace_product (
    shop_id           bigint NOT NULL REFERENCES core.shop(id),
    platform_item_id  text NOT NULL,
    platform_sku      text NOT NULL DEFAULT '',
    name              text NOT NULL,
    price             numeric(18,2),
    stock_on_platform int,
    status            text,
    product_id        bigint REFERENCES core.product(id),   -- ghép với SKU chung (ERP tự ghép/tay)
    updated_at        timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, platform_item_id, platform_sku)
);

-- Giao dịch ví (tiền về ví) — cho NMV chính xác và đối soát ví (F-25), khi có API.
CREATE TABLE raw.wallet_transaction (
    shop_id            bigint NOT NULL REFERENCES core.shop(id),
    platform_txn_id    text NOT NULL,
    occurred_at        timestamptz NOT NULL,
    txn_type           text NOT NULL,     -- escrow_release, withdrawal, adjustment, ads_topup...
    amount             numeric(18,2) NOT NULL,
    platform_order_id  text,
    payload            jsonb,
    updated_at         timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (shop_id, platform_txn_id)
);

-- ---------------------------------------------------------------------------
-- Quảng cáo (Shopee Ads, TikTok GMV Max, Meta, Google)
-- ---------------------------------------------------------------------------

-- Chi phí & kết quả quảng cáo theo ngày, mức chiến dịch.
CREATE TABLE raw.ads_daily (
    ad_account_id   bigint NOT NULL,          -- FK ads.ad_account
    campaign_id     text NOT NULL,
    metric_date     date NOT NULL,
    campaign_name   text,
    campaign_type   text,                     -- shopee: search/discovery/gmv_max...; tiktok: gmv_max_product / gmv_max_live...
    shop_id         bigint REFERENCES core.shop(id),  -- với quảng cáo sàn
    cost            numeric(18,2) NOT NULL,
    ads_gmv         numeric(18,2),
    orders          int,
    impressions     bigint,
    clicks          bigint,
    source          text NOT NULL CHECK (source IN ('api', 'scrape', 'manual_import')),
    sync_run_id     bigint REFERENCES raw.sync_run(id),
    payload         jsonb,
    updated_at      timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (ad_account_id, campaign_id, metric_date)
);

-- Theo giờ cho cảnh báo ads theo giờ (F-13, advertising QT-03).
CREATE TABLE raw.ads_hourly (
    ad_account_id  bigint NOT NULL,
    campaign_id    text NOT NULL,
    hour_start     timestamptz NOT NULL,
    cost           numeric(18,2) NOT NULL,
    ads_gmv        numeric(18,2),
    orders         int,
    updated_at     timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (ad_account_id, campaign_id, hour_start)
);

-- Hiệu quả từng video (creative) trong GMV Max (F-03, advertising QT-06).
CREATE TABLE raw.ads_creative_daily (
    ad_account_id  bigint NOT NULL,
    campaign_id    text NOT NULL,
    creative_id    text NOT NULL,
    metric_date    date NOT NULL,
    creative_name  text,
    delivery_status text,
    cost           numeric(18,2),
    ads_gmv        numeric(18,2),
    orders         int,
    impressions    bigint,
    updated_at     timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (ad_account_id, campaign_id, creative_id, metric_date)
);

-- ---------------------------------------------------------------------------
-- Kho Seven Seas (integrations QT-03, warehouse QT-01)
-- ---------------------------------------------------------------------------

CREATE TABLE raw.inventory_snapshot (
    snapshot_date  date NOT NULL,
    warehouse_code text NOT NULL DEFAULT 'SEVEN_SEAS',
    sku            text NOT NULL,
    product_id     bigint REFERENCES core.product(id),
    qty_on_hand    int NOT NULL,
    qty_available  int,
    qty_reserved_b2b int,                 -- tồn dành cho B2B nếu Seven Seas tách được (reporting QT-21)
    updated_at     timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (snapshot_date, warehouse_code, sku)
);

CREATE TABLE raw.warehouse_document (
    warehouse_code  text NOT NULL DEFAULT 'SEVEN_SEAS',
    doc_no          text NOT NULL,
    doc_type        text NOT NULL CHECK (doc_type IN ('inbound', 'outbound', 'return', 'transfer', 'adjustment')),
    doc_date        date NOT NULL,
    partner         text,                 -- nhà cung cấp / khách B2B / sàn
    note            text,
    payload         jsonb,
    updated_at      timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (warehouse_code, doc_no)
);

CREATE TABLE raw.warehouse_document_line (
    warehouse_code  text NOT NULL,
    doc_no          text NOT NULL,
    line_no         int NOT NULL,
    sku             text NOT NULL,
    qty             int NOT NULL,
    PRIMARY KEY (warehouse_code, doc_no, line_no),
    FOREIGN KEY (warehouse_code, doc_no) REFERENCES raw.warehouse_document (warehouse_code, doc_no)
);

-- ---------------------------------------------------------------------------
-- B2B (bán sỉ cho chuỗi). Nguồn chưa rõ (Excel offline / phần mềm khác) → nhập file trước.
-- ---------------------------------------------------------------------------
CREATE TABLE raw.b2b_sale (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sale_date      date NOT NULL,
    customer       text NOT NULL,         -- Thế Giới Di Động, CellphoneS...
    brand_id       bigint NOT NULL REFERENCES core.brand(id),
    sku            text,
    qty            int,
    amount         numeric(18,2) NOT NULL,
    source         text NOT NULL CHECK (source IN ('api', 'scrape', 'manual_import')),
    manual_import_batch_id bigint REFERENCES raw.manual_import_batch(id),
    updated_at     timestamptz NOT NULL DEFAULT now()
);
