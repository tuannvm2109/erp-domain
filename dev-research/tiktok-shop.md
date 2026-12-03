# TikTok Shop + TikTok GMV Max

Liên quan: F-02 (đồng bộ TikTok Shop, GMV Max), F-03 (gợi ý loại/giữ video GMV Max), F-04–F-08.

## Có 2 hệ thống API khác nhau
| | TikTok Shop Open API | TikTok API for Business |
|---|---|---|
| Dùng cho | Shop: đơn, sản phẩm, tài chính, analytics shop/video/LIVE | Quảng cáo: Ads Manager, **GMV Max** |
| Đăng ký ở | TikTok Shop Partner Center (`partner.tiktokshop.com`) | `business-api.tiktok.com` |
| Xác thực | OAuth 2.0: App Key, App Secret, Service ID | OAuth advertiser |

→ Cần **2 app riêng** và lưu dữ liệu 2 nguồn. 🟡 Số liệu GMV Max lấy từ Business API có thể không khớp với báo cáo TikTok Ads thường vì là hai sản phẩm báo cáo khác nhau. [1]

## TikTok Shop Open API
- 🟡 Khi đăng ký Partner Center phải chọn: **Seller in-house developer** (app riêng truy cập dữ liệu của shop mình) hoặc **App developer / ISV** (app public, seller nào uỷ quyền cũng truy cập được, phải qua review compliance và pháp lý). Đây là lựa chọn ảnh hưởng lớn nhất. [2]
- 🟡 Seller in-house: xác minh bằng email admin TikTok Shop, được duyệt ngay. [3]
- 🟡 App type **Custom** (cho shop mình hoặc phân phối trực tiếp tới một số seller) và **Public** (lên App Store) có cùng mức quyền API. [4] → Custom app có thể là lựa chọn cho agency có nhiều shop. ❓ Cần xác nhận cho thị trường Việt Nam.
- 🟡 Nhóm Analytics có sẵn: hiệu quả shop (theo ngày, theo giờ), sản phẩm, SKU, **video** (tổng quan, danh sách, chi tiết, sản phẩm trong video), **LIVE** (tổng quan, danh sách, theo phút, sản phẩm trong LIVE). [5] → Đáp ứng tốt "Live, Video" mà chuyên gia cần.
- 🟡 Endpoint có version theo ngày, VD `/analytics/202509/shop/performance`. [6] Phải theo dõi khi TikTok ra version mới.
- 🟡 Có API Affiliate (chiến dịch open/target collaboration). [7]

## GMV Max (TikTok Business API)
- 🟡 Business API v1.3 có báo cáo GMV Max theo 4 cấp: chiến dịch, sản phẩm, **creative (video)**, livestream. [1]
- 🟡 Có danh sách store GMV Max và các chỉ số chi phí, doanh thu, đơn, chi phí/đơn, trạng thái phân phối creative. [8]
- ❓ F-03 "loại/giữ video trong chiến dịch": cần kiểm tra Business API có endpoint **bật/tắt creative** trong GMV Max không. Một số toolkit có nhắc thao tác GMV Max ở chế độ mặc định tắt. [9] Nếu chỉ đọc được, hệ thống chỉ gợi ý, người chạy vẫn thao tác tay trên TikTok (phù hợp với yêu cầu "có người xác nhận").

## Việc cần làm
- [ ] Hỏi: các shop TikTok của 8 brand đứng tên ai → chọn in-house hay ISV.
- [ ] Đăng ký Partner Center, tạo Custom app, thử đọc Analytics video/LIVE của 1 shop.
- [ ] Đăng ký Business API, thử đọc báo cáo GMV Max cấp creative.
- [ ] Kiểm tra endpoint thao tác creative GMV Max (F-03).

## Nguồn
1. Adriel, TikTok GMV Max data reference: https://docs.adriel.com/data-sources/o-z/tiktok-gmv-max/data-reference
2. Apideck, tạo app TikTok Shop Partner Center: https://developers.apideck.com/connectors/tiktok/docs/application_owner+oauth_credentials
3. OttoKit, kết nối TikTok Shop: https://ottokit.com/docs/connect-tiktok-shop-to-ottokit/
4. Unified.to, setup TikTok Shop app: https://unified.to/blog/how_to_setup_a_tiktok_shop_application.md
5. Celigo, danh sách TikTok Shop API: https://docs.celigo.com/hc/en-us/articles/18704697472667
6. Daasity, TikTok Shop integration spec: https://help.daasity.com/core-concepts/data-integrations/setup-guides/digital-integrations/tiktok-shop/integration-specifications
7. TikTok for Developers, Affiliate APIs: https://developers.tiktok.com/blog/2024-tiktok-shop-affiliate-apis-launch-developer-opportunity
8. Supermetrics, GMV Max reporting: https://docs.supermetrics.com/docs/tiktok-ads-smart-ads-and-gmv-max-campaign-reporting-august-10-2026
9. Composio, TikTok Ads toolkit: https://docs.composio.dev/toolkits/tiktok_ads.md
