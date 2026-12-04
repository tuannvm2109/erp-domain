# Hợp đồng dữ liệu thô (công cụ lấy dữ liệu → ERP)

Nguồn nghiệp vụ: `reporting` QT-00 (ERP tự tính, công cụ chỉ lấy dữ liệu thô), `marketplace-data` QT-01..QT-03, `advertising` QT-01, `integrations` QT-03.
Bảng: `schema/05_raw.sql`. Kiến thức về API từng sàn: `dev-research/`.

## 1. Nguyên tắc

1. Công cụ lấy dữ liệu **chỉ ghi** schema `raw` (tài khoản database riêng, chỉ có quyền trên `raw`). ERP **chỉ đọc** `raw`.
2. **Upsert theo khoá tự nhiên**, không sinh bản trùng. Đơn bị huỷ/hoàn sau vài ngày → ghi đè chính dòng đó, cập nhật `updated_at`.
3. Mỗi lần chạy ghi **một dòng `raw.sync_run`** trước khi bắt đầu (`running`) và cập nhật khi xong (`succeeded`/`retrying`/`failed`). Dashboard đọc bảng này để hiện "shop nào đang lỗi".
4. Mỗi dòng dữ liệu có `source`: `api`, `scrape` (cách đăng nhập trang người bán hiện tại), `manual_import` (file Excel khi lỗi).
5. Giữ **bản gốc** (`payload jsonb`) cho đơn hàng, số ngày, ads: đổi công thức thì tính lại được mà không phải gọi API lại.
6. Tiền VND, `numeric(18,2)`. Ngày (`metric_date`) theo giờ Việt Nam. Thời điểm (`*_at`) có múi giờ.
7. ERP sau khi đọc **không sửa** `raw` trừ 2 trường hợp có ghi nhật ký: CEO/người phụ trách triển khai sửa dữ liệu đồng bộ (organization QT-07) và nhập file khi lỗi.

## 2. Dataset, lịch, khoá

| Dataset | Bảng | Khoá upsert | Lịch | Dùng cho |
|---|---|---|---|---|
| Số liệu ngày của shop | `shop_daily` | shop_id, metric_date | 07:30 hằng ngày (ngày hôm trước) + nút cập nhật | Bảng chỉ số, R1, R2, R7, R9 |
| GMV theo kênh con | `shop_daily_subchannel` | shop_id, metric_date, subchannel | cùng lịch | Tỉ trọng kênh, R8 |
| Số theo giờ hôm nay | `shop_hourly` | shop_id, hour_start | theo giờ (nếu có API) | Trang shop phần "hôm nay" (QT-20) |
| Đơn hàng | `marketplace_order`, `marketplace_order_item` | shop_id, platform_order_id | 07:30 + cập nhật lại đơn 60 ngày gần nhất | NMV, hoàn/huỷ, đối soát |
| Live / Video | `content_performance_daily` | shop_id, content_type, content_id, metric_date | 07:30 | Báo cáo kênh Live, Video |
| Sản phẩm | `marketplace_product` | shop_id, platform_item_id, platform_sku | hằng ngày | Ghép SKU với kho |
| Giao dịch ví | `wallet_transaction` | shop_id, platform_txn_id | hằng ngày | NMV chính xác, đối soát ví (F-25) |
| Ads theo ngày | `ads_daily` | ad_account_id, campaign_id, metric_date | theo giờ (cập nhật ngày hiện tại) | R4, R5, R6, R10, báo cáo ads |
| Ads theo giờ | `ads_hourly` | ad_account_id, campaign_id, hour_start | theo giờ | Cảnh báo ads theo giờ (F-13) |
| Video trong GMV Max | `ads_creative_daily` | ad_account_id, campaign_id, creative_id, metric_date | hằng ngày | Gợi ý loại/giữ video (F-03) |
| Tồn kho | `inventory_snapshot` | snapshot_date, warehouse_code, sku | 07:00 + nút lấy ngay | Báo cáo tồn kho |
| Phiếu kho | `warehouse_document(+line)` | warehouse_code, doc_no | 07:00 | Phiếu nhập/xuất |
| Bán B2B | `b2b_sale` | (nhập file, chưa có khoá tự nhiên) | khi nhập | Báo cáo B2B |

## 3. Lấy lịch sử ban đầu

| Dữ liệu | Cần tối thiểu | Vì sao |
|---|---|---|
| `shop_daily`, `ads_daily` | **90 ngày** trước ngày chạy chính thức (tốt nhất 13 tháng) | R5 dùng ROAS 90 ngày; mốc so sánh cần 4 tuần; so cùng kỳ tháng trước; biểu đồ 28 ngày |
| Đơn hàng | 60 ngày | NMV và đơn hoàn/huỷ |
| Shopee Ads | Lấy ngay khi có API | API chỉ trả ~180 ngày gần nhất (dev-research/shopee.md), mất là mất |

Chạy lấy lịch sử với `sync_run.trigger = 'backfill'`.

## 4. Lỗi và thử lại (marketplace-data QT-02, QT-03)

```
07:30 chạy (attempt 1) ── lỗi ──> status=retrying ── +30' ──> attempt 2 ── ... ──> attempt 3 lỗi ──> status=failed
                                                                                         │
                                       Dashboard hiện "Shop X chưa cập nhật từ <ngày>"  ◄─┘
                                       Quản lý: bấm đồng bộ lại, hoặc nhập file Excel từ sàn
```

- Khoảng thử lại và số lần nằm trong `core.setting` (`sync.retry_interval_minutes`, `sync.max_retries`).
- Thiếu số thì **để trống (NULL)**, không ghi chữ báo lỗi vào ô số (QT-03), để các phép cộng vẫn chạy.
- File Excel nhập tay tạo `raw.manual_import_batch`, các dòng ghi `source='manual_import'`. Khi đồng bộ chạy lại thành công, số API ghi đè số nhập tay và lô chuyển `reconciled` ("thống nhất dữ liệu").

## 5. Ghép brand cho chi phí quảng cáo (advertising QT-02)

1. Tài khoản ads gắn sẵn brand (`ads.ad_account.brand_id`) → mọi chiến dịch thuộc brand đó.
2. Không có: tách mã brand ở đầu tên chiến dịch theo quy ước `<BRANDCODE>_...` (VD `ANKER_Sale12.12`) → `ads.campaign_brand.method='name_rule'`.
3. Vẫn không ra: vào danh sách "chưa gán brand", nhân viên Vận hành gán tay (`method='manual'`).

Quy ước đặt tên chiến dịch cần chuyên gia xác nhận (handoff mục 5).
