# Kho thuê Seven Seas Logistics (7Smarine)

Liên quan: F-20 (kho: phiếu nhập/xuất, đơn mua, trả hàng), F-34 (báo cáo tồn kho), F-35 (kết nối phần mềm kho).

- ❓ **Không tìm thấy tài liệu API công khai** cho phần mềm kho của Seven Seas / 7Smarine. Kết quả tìm kiếm chỉ ra thông tin vận tải của các công ty trùng tên.
- Đây là rủi ro cao nhất: dữ liệu tồn kho thật nằm ở bên thứ ba.

## Hỏi bên kho (qua phòng Chuỗi cung ứng)
1. Phần mềm kho tên gì, do ai phát triển?
2. Có API cho khách hàng không? Nếu có: tài liệu, cách cấp quyền, phí.
3. Nếu không có API: có xuất file tự động (Excel/CSV theo lịch, gửi email, SFTP) không?
4. Có cổng web cho khách xem tồn kho không? (phương án cuối: nhập tay hoặc import file).
5. Đơn từ Shopee/TikTok có đi thẳng vào phần mềm kho không, hay Eroc phải đẩy sang?

## Phương án theo câu trả lời
| Bên kho có | Cách làm |
|---|---|
| API | Đồng bộ tự động như các sàn |
| File xuất theo lịch | Job đọc file định kỳ, import vào ERP |
| Chỉ có cổng web | Nhập tay / import Excel tay, chấp nhận trễ |

Khi chưa có câu trả lời, nên thiết kế module Kho của ERP sao cho **nguồn dữ liệu tồn kho có thể thay đổi** (API / file / tay).
