# Meta (Facebook) Ads + Google Ads

Liên quan: F-10 (tổng hợp chi phí ads tuần/tháng), F-11 (agent AI Facebook Ads mua ngoài), F-12 (chi phí Facebook theo bài, theo brand).

## Meta Marketing API
- ✅ Chỉ đọc báo cáo quảng cáo của tài khoản mình sở hữu hoặc được chủ tài khoản cấp quyền: cần quyền `ads_read` kèm tính năng truy cập Marketing API. [1]
- ✅ Từ 04/05/2026, "Ads Management Standard Access" đổi tên thành **Marketing API Access Tier**; mức thấp gọi là "Limited Access". Không cần sửa code. [2]
- ✅ Mức Limited (mặc định) bị giới hạn tốc độ, Business Manager hạn chế, 1 system user + 1 admin system user. Mức Full (sau App Review) có giới hạn cao hơn và toàn bộ Business Manager API. [3]
- ✅ Giới hạn insights tính theo từng tài khoản quảng cáo mỗi giờ, phụ thuộc tier và số quảng cáo đang chạy. [4]
- Hướng làm: tạo app Meta trong Business Manager của Eroc, dùng **system user token** để đồng bộ định kỳ. Thử Limited trước, nếu bị rate limit thì nộp App Review.
- F-12 "chi phí theo bài": Insights có breakdown theo ad/creative. ❓ Map "bài" (bài đăng fanpage) với ad và map ad với brand: cần quy ước đặt tên chiến dịch hoặc bảng mapping. Hỏi chuyên gia ở Giai đoạn 3.
- F-11 (agent mua ngoài): không cần tự xây, chỉ cần kiểm tra công cụ đó có cho xuất dữ liệu / log thay đổi ngân sách để đưa vào ERP không.

- Cách đồng bộ cụ thể (insights level=ad theo ngày, lấy lại 7 ngày gần nhất, map `actions`, phân trang): xem `reference-erp-smes.md` mục 2.

## Google Ads API
- ✅ Cần **developer token** lấy từ API Center của tài khoản Google Ads manager (MCC). [5]
- ✅ Token mới chỉ có quyền Test (chỉ gọi được tài khoản test); muốn đọc tài khoản thật phải xin **Basic** hoặc **Standard**. [6]
- ✅ Basic: tối đa 15.000 operation/ngày, đủ cho đa số trường hợp. [7]
- ✅ Từ 2026 Google chuyển mức truy cập sang gắn với Google Cloud project, và Basic Access yêu cầu đã xác minh OAuth brand. [8][9]
- Việc: kiểm tra Eroc đã có MCC chưa, chi Google Ads bao nhiêu. Nếu chi ít, có thể nhập tay hoặc dùng connector có sẵn thay vì xin API.

## Nguồn
1. Meta, Marketing API Access: https://developers.facebook.com/docs/marketing-api/access/
2. Meta, cập nhật Ads Management Standard Access: https://developers.meta.com/blog/updates-to-ads-management-standard-access-feature/
3. Meta, Authorization: https://developers.facebook.com/documentation/ads-commerce/marketing-api/get-started/authorization
4. Meta, Rate limiting: https://developers.facebook.com/docs/marketing-api/overview/rate-limiting
5. Google, Developer Token: https://developers.google.com/google-ads/api/docs/first-call/dev-token
6. Google, Obtain a developer token: https://developers.google.com/google-ads/api/docs/get-started/dev-token?authuser=6
7. Google, Access levels: https://developers.google.com/google-ads/api/docs/access-levels?authuser=5
8. Google Ads Developer Blog, onboarding mới (09/2026): https://developers.google.com/ads/blog/posts/2026/09/new-onboarding-experience-for-google-ads-api
9. Google, API policy: https://developers.google.com/google-ads/api/docs/api-policy
