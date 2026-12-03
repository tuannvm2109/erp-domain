# Dữ liệu sàn

> Trạng thái: Nháp (đang phỏng vấn) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-03

## 1. Mục đích
Lấy dữ liệu bán hàng từ các sàn thương mại điện tử về một chỗ để các vùng khác (báo cáo, quảng cáo, trợ lý AI) dùng. Tính năng: F-01 (Shopee, cho 8 brand: sản phẩm, đơn hàng, quảng cáo, Live, Video, Affiliate, hoàn/huỷ, tiền về ví), F-02 (TikTok Shop: tổng quan, quảng cáo GMV Max). Làm Shopee và TikTok Shop trước; Lazada để sau.

Hiện tại (theo lời chuyên gia):
- Chuyên gia (Dev) có một công cụ tự viết, tự đăng nhập vào từng shop trên trang người bán và lấy số liệu về hằng ngày.
- Dự định nâng cấp công cụ này sang lấy dữ liệu qua kết nối chính thức của sàn (API).

Cách lấy dữ liệu (chuyên gia quyết định):
- Việc lấy dữ liệu từ sàn do một công cụ riêng bên ngoài hệ thống ERP làm. Công cụ đó đẩy dữ liệu vào một kho dữ liệu chung.
- Hệ thống ERP chỉ đọc từ kho dữ liệu đó, không tự lấy trực tiếp từ sàn.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Brand | `Brand` | Nhãn hiệu. Một brand có 1–3 shop (gian hàng) trên các sàn | Anker | Shop |
| Shop (gian hàng) | `Shop` | Gian hàng của một brand trên một sàn (Shopee, TikTok Shop, Lazada) | Gian hàng Anker trên Shopee | Brand |

## 3. Đối tượng
Chưa có

## 4. Vòng đời / trạng thái
Chưa có

## 5. Quy tắc nghiệp vụ
Chưa có

## 6. Vai trò và quyền
Dữ liệu đồng bộ chỉ Dev và CEO sửa được (xem `contexts/organization/README.md`, QT-07). Ai cũng xem được báo cáo bán hàng của mọi brand (QT-04 vùng Tổ chức).

## 7. Thông báo
Chưa có

## 8. Liên quan tới vùng khác
Chưa có

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [ ] Một brand có thể có nhiều shop trên cùng một sàn không?
