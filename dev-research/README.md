# Dev Research: kết nối bên ngoài

> Thư mục này là **ghi chú kỹ thuật của dev**, không phải nghiệp vụ.
> Nguồn sự thật về nghiệp vụ vẫn là `domain/`. Agent phỏng vấn không đọc và không sửa thư mục này.
> Research lần đầu: 2026-12-03. Thông tin về API thay đổi thường xuyên, luôn kiểm tra lại trên tài liệu chính thức trước khi code.

## Mức độ tin cậy

Mỗi nhận định trong các file được đánh dấu:
- ✅ **Chính thức**: lấy từ tài liệu / trang của chính nhà cung cấp.
- 🟡 **Bên thứ ba**: lấy từ tài liệu của connector / SDK / đối tác tích hợp, nhiều khả năng đúng nhưng cần kiểm tra.
- ❓ **Chưa rõ**: không tìm được nguồn, phải hỏi nhà cung cấp hoặc thử thực tế.

## Bảng tổng hợp

| Kết nối | Tính năng liên quan | Có API? | Cách được cấp quyền | Rủi ro | File |
|---|---|---|---|---|---|
| Shopee (shop) | F-01, F-04–F-07, F-25 | ✅ Có (Open Platform v2) | Đăng ký developer + Shopee duyệt app | 🔴 Cao: chọn sai loại developer là không sửa được | [shopee.md](shopee.md) |
| Shopee Ads | F-08, F-10, F-13, F-27 | 🟡 Có (module Ads trong Open API) | Cùng app Shopee | 🟠 Trung bình: lịch sử chỉ ~180 ngày | [shopee.md](shopee.md) |
| TikTok Shop | F-02, F-04–F-07 | ✅ Có (Partner Center) | Seller in-house hoặc App developer (ISV) | 🔴 Cao: in-house chỉ cho 1 shop | [tiktok-shop.md](tiktok-shop.md) |
| TikTok GMV Max | F-02, F-03, F-08 | 🟡 Có, nhưng ở **TikTok Business API** (API quảng cáo), không phải Shop API | App Business API + OAuth advertiser | 🟠 Trung bình: 2 hệ thống API, 2 app | [tiktok-shop.md](tiktok-shop.md) |
| Lazada | F-01 (ưu tiên thấp) | ✅ Có (Open Platform) | Self-Developed (doanh nghiệp) | 🟢 Thấp | [lazada.md](lazada.md) |
| Meta (Facebook) Ads | F-10, F-11, F-12 | ✅ Có (Marketing API) | App + quyền `ads_read`, có thể cần App Review | 🟢 Thấp nếu chỉ đọc tài khoản của mình | [meta-google-ads.md](meta-google-ads.md) |
| Google Ads | F-10 | ✅ Có (Google Ads API) | Xin Basic Access, cần brand verification | 🟠 Trung bình: thời gian duyệt | [meta-google-ads.md](meta-google-ads.md) |
| Zalo | F-09, F-14 | ✅ OA OpenAPI + nhóm GMF; 🟡 **Zalo Bot Platform** (chuyên gia chọn, 2026-12-04) | Bot Token (Zalo Bot) hoặc OA doanh nghiệp | 🟠 Trung bình: cần thử bot gửi được vào nhóm chưa | [zalo.md](zalo.md) |
| DingTalk | F-35 | ✅ Có (bot nhóm, Open Platform) | Admin tổ chức DingTalk tạo app | 🟢 Thấp cho gửi tin; ❓ cho đọc file | [dingtalk-lark.md](dingtalk-lark.md) |
| Lark | F-35 ("nếu được") | ✅ Có (open.larksuite.com) | Custom app trong tổ chức Lark | 🟢 Thấp; bản free giới hạn 10.000 lượt/tháng | [dingtalk-lark.md](dingtalk-lark.md) |
| MISA AMIS Kế toán | F-33 | ✅ Có kết nối API | Bật trong AMIS, xin tài liệu dev từ MISA | 🟠 Trung bình: chủ yếu chiều **đẩy vào** MISA | [misa.md](misa.md) |
| Kho 7Smarine (Seven Seas) | F-20, F-34, F-35 | ❓ Không tìm thấy API công khai | Phải hỏi trực tiếp bên kho | 🔴 Cao: có thể không có API | [7smarine.md](7smarine.md) |

**Chưa research** (chuyên gia xếp Giai đoạn 2): F-26 chatbot trả lời khách trên Shopee/TikTok (cần API chat của sàn), F-27 tự động chỉnh ngân sách ads (cần quyền ghi, không chỉ đọc).

## 5 việc dev nên làm trước khi chốt thứ tự tính năng

1. **Xác định mô hình sở hữu shop.** 8 brand đang nằm trên bao nhiêu tài khoản seller Shopee / TikTok? Shop nào của Eroc, shop nào của đối tác? Câu trả lời quyết định đăng ký Shopee/TikTok theo loại **Seller** hay **Third-party / ISV**. Shopee **không cho đổi loại sau khi nộp**. Xem `shopee.md`. Có thể hỏi chuyên gia qua `/interview` (đã liên quan OQ về "gian hàng vận hành cùng đối tác").
2. **Đăng ký tài khoản developer Shopee và TikTok Shop sớm**, vì có bước duyệt. Làm song song khi phỏng vấn tiếp.
3. **Hỏi bên kho 7Smarine** có API / xuất file tự động không. Nếu không, Kho phải nhập tay hoặc import Excel.
4. **Chốt cách gửi tin Zalo** (F-09, F-14) với chuyên gia: dùng nhóm GMF do Zalo OA tạo mới, chuyển sang DingTalk/Lark, hay chỉ gửi trong hệ thống. Không nên dùng thư viện Zalo không chính thức (rủi ro khoá tài khoản).
5. **Cân nhắc mua thay vì tự xây** cho phần đồng bộ sàn: các ERP sàn có sẵn (BigSeller…) hoặc connector dữ liệu (Supermetrics, Windsor…) đã làm sẵn Shopee/TikTok/Ads. Xem `architecture-notes.md`.

## File khác
- [reference-erp-smes.md](reference-erp-smes.md): đọc repo tham khảo ERP-SMEs — có code Meta Ads, Google Drive, trợ lý AI; **không có Shopee/TikTok**.
- [architecture-notes.md](architecture-notes.md): hệ quả kiến trúc (đồng bộ, lưu trữ, token, quy mô 50.000 đơn/tháng/brand), mua hay xây.
