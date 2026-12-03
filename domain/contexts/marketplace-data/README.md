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
### Đơn hàng (từ sàn)
- **Là gì:** đơn hàng khách đặt trên một shop của sàn.
- **Thông tin cần lưu:** lấy tất cả những gì sàn cung cấp được (chuyên gia yêu cầu). Danh sách cụ thể: Chưa có.
- **Ai tạo / ai sửa / ai xem / ai xoá:** do công cụ lấy dữ liệu đưa vào; chỉ Dev và CEO sửa (QT-07 vùng Tổ chức); ai cũng xem được (QT-04 vùng Tổ chức).

Các loại dữ liệu khác của F-01 (sản phẩm, quảng cáo, Live, Video, Affiliate, hoàn/huỷ, tiền về ví) và F-02: Chưa có chi tiết.

## 4. Vòng đời / trạng thái
Chưa có

## 5. Quy tắc nghiệp vụ
### QT-01: Đồng bộ mỗi sáng 07:30, có nút cập nhật khi cần
- **Thì:** mỗi ngày dữ liệu sàn được lấy về một lần vào 07:30 sáng, trước giờ đi làm. Khi đang dùng, người dùng bấm nút cập nhật để lấy dữ liệu mới nhất ngay lúc đó.
- **Ví dụ:** 07:30 sáng 03/12 hệ thống lấy dữ liệu về; đầu giờ làm mọi người xem được kết quả trọn ngày 02/12. 14:00 cùng ngày, nhân viên Vận hành bấm cập nhật để xem đơn hàng sáng nay của shop Anker trên Shopee.
- **Ghi chú:** nút cập nhật cần lấy dữ liệu qua kết nối chính thức của sàn (API). Cách hiện tại (tự đăng nhập từng shop) chỉ lấy mỗi ngày một lần.
- **Chưa rõ:** ai được bấm cập nhật; có giới hạn số lần bấm không.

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
