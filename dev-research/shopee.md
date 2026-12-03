# Shopee Open Platform

Liên quan: F-01 (đồng bộ dữ liệu Shopee 8 brand), F-04–F-07 (dashboard), F-08/F-10/F-13/F-27 (quảng cáo), F-25 (đối soát ví).

## Tổng quan
- ✅ API chính thức là **Shopee Open Platform v2** tại `open.shopee.com`. Dành cho seller tự có ERP và đội dev; nếu dùng phần mềm bên thứ ba thì nhà cung cấp đó tự lo. [1]
- 🟡 Phạm vi API: cấu hình shop, sản phẩm/SKU, đơn hàng, vận chuyển & in vận đơn, hoàn/trả, khuyến mãi/voucher, thanh toán, push notification. [2]
- 🟡 Ngoài ra có các nhóm: Ads (quảng cáo CPC), Affiliate AMS (tiếp thị liên kết: chiến dịch, hiệu quả sản phẩm, gợi ý affiliate), Media (upload video/ảnh). [3]
- 🟡 Xác thực: Partner ID + Partner Key của app; mỗi shop cấp quyền qua luồng OAuth và nhận access token riêng; **mọi request phải ký HMAC-SHA256**. [4]
- 🟡 Access token hết hạn sau ~4 giờ, cần refresh tự động; giới hạn gọi tính theo từng shop. [5] → ❓ con số chính xác phải xem trong Console.

## ⚠️ Quyết định quan trọng nhất: loại developer
- ✅ Shopee có 2 loại developer: **Shopee Seller** (công ty bán hàng trên Shopee) và **Third-party Partner Platform** (công ty cung cấp dịch vụ/ERP cho seller khác, cần giấy phép kinh doanh, tài khoản test và URL dịch vụ để Shopee duyệt). [6][7]
- ✅ **Loại developer không đổi được sau khi nộp.** [7]
- 🟡 Với loại Seller, app thường chọn category **Seller In House System**. [8]
- ❓ **Eroc là agency**, có shop của chính mình và shop "vận hành cùng đối tác". Nếu shop đối tác đứng tên công ty khác, app Seller In House của Eroc **có thể không được cấp quyền** vào các shop đó → cần loại Third-party. Phải xác nhận:
  1. 8 brand nằm trên bao nhiêu tài khoản seller, đứng tên pháp nhân nào?
  2. Shopee Việt Nam có cho app Seller In House kết nối nhiều shop của nhiều pháp nhân không?
  → Hỏi account manager Shopee của Eroc **trước khi** đăng ký.
- 🟡 Có API cấp "merchant" cho tài khoản Shopee Mall sở hữu nhiều shop (danh sách shop, kho của merchant). [9] Có thể hữu ích nếu brand là Mall.

## Dữ liệu chuyên gia yêu cầu (F-01) và khả năng lấy qua API

| Dữ liệu | Có qua API? | Ghi chú |
|---|---|---|
| Sản phẩm | ✅ | Product API |
| Đơn hàng | ✅ | Order API, có push notification khi đơn đổi trạng thái |
| Hoàn / huỷ | ✅ | Returns API + trạng thái đơn |
| Quảng cáo | 🟡 | Ads API: hiệu quả CPC theo ngày (hiển thị, click, chi phí, GMV, đơn). **Chỉ lấy được ~180 ngày gần nhất** [10] → phải lưu dần từ ngày đầu |
| Affiliate | 🟡 | AMS API có hiệu quả chiến dịch & sản phẩm [3] |
| Live | ❓ | Không thấy API hiệu quả livestream cho seller. Có thể phải tải báo cáo từ Seller Center |
| Video | ❓ | Có API upload video; chưa thấy API hiệu quả video |
| Tiền về ví | 🟡 | Có nhóm Payment (escrow, giao dịch ví) → cần kiểm tra chi tiết trường dữ liệu cho đối soát (F-25) |
| Traffic / lượt xem shop | ❓ | Chưa xác nhận |

## Việc cần làm
- [ ] Hỏi chuyên gia + account manager: mô hình sở hữu shop (xem trên).
- [ ] Đăng ký developer, tạo app sandbox, thử lấy đơn của 1 shop.
- [ ] Xác nhận API Live/Video/traffic. Nếu không có: chấp nhận nhập file Excel từ Seller Center (đang làm thủ công, lưu trên DingTalk).
- [ ] Ghi rate limit thực tế, thời gian sống của token.

## Nguồn
1. Shopee, form yêu cầu OpenAPI: https://docs.google.com/forms/d/e/1FAIpQLSeCSsRHQSoQvZccOSHIl5DZAPIkSnS4ivN0Z6rp6N7JIoofvQ/viewform
2. APIs.io, hồ sơ Shopee: https://apis.io/providers/shopee/
3. Celigo, danh sách Shopee API: https://docs.celigo.com/hc/en-us/articles/18977971017883-Available-Shopee-APIs
4. publicapis.io, Shopee API: https://publicapis.io/shopee-api
5. Inlinex, hướng dẫn tích hợp Shopee: https://developer.inlinex.com.sg/blog/shopee-api-integration-guide-sellers
6. Shopee Brazil, quy trình xin API: https://seller.shopee.com.br/edu/article/3445/API--Access-Request-Process
7. Shopee, hướng dẫn developer Open Platform 2.0 (TW, PDF): https://deo.shopeemobile.com/shopee/seller/seller_cms/edd959fae4f7baa833db5e3e12c09e7b/%5BOpen%20API%5DTW%20%E9%96%8B%E7%99%BC%E6%8C%87%E5%8D%97%20(2021_08_20).pdf
8. Qiscus, tạo app Shopee: https://documentation.qiscus.com/app-center/shopee
9. API Evangelist, Shopee: https://providers.apievangelist.com/providers/shopee/
10. Adriel, Shopee Ads data reference: https://docs.adriel.com/data-sources/o-z/shopee-ads/data-reference
