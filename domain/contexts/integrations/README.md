# Kết nối bên ngoài

> Trạng thái: Nháp | Người cung cấp: chuyên gia nghiệp vụ | Cập nhật: 2026-12-04

## 1. Mục đích
Dữ liệu đang nằm ở nhiều nơi: DingTalk, phần mềm kho của Seven Seas (7Smarine, bên cho công ty thuê kho), và có thể cả Lark. Vùng này kết nối hệ thống mới với các phần mềm đó (F-35, Để sau). Hiện DingTalk là nơi lưu trữ cuối cùng mọi dữ liệu: file Excel báo cáo bán hàng tải từ sàn, file ads đối soát, invoice Facebook.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| DingTalk | `DingTalk` | Phần mềm làm việc của công ty mẹ bên Trung Quốc; nơi lưu trữ cuối cùng mọi dữ liệu | File báo cáo bán hàng Shopee tải từ sàn | Lark |

## 3. Đối tượng
Chưa có.

## 4. Vòng đời / trạng thái
Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Trao đổi dữ liệu hai chiều với DingTalk
- **Khi:** đã có hệ thống mới.
- **Thì:** cả hai chiều: hệ thống lấy file trên DingTalk về để đọc số liệu, và tự gửi báo cáo/file lên DingTalk để lưu. DingTalk vẫn là nơi lưu trữ cuối cùng, vì công ty mẹ ở bên Trung Quốc (chuyên gia trả lời OQ-004, 2026-12-04).
- **Ví dụ (giả định):** file báo cáo bán hàng Shopee tháng 11 nằm trên DingTalk được hệ thống lấy về đọc số liệu doanh số; báo cáo tháng 11 do hệ thống làm xong được gửi lên DingTalk để công ty mẹ xem và lưu.

### QT-02: Gửi lên DingTalk mỗi tháng một lần, chỉ file thật sự quan trọng
- **Khi:** mỗi tháng.
- **Thì:** trước mắt hệ thống chỉ gửi những file thật sự quan trọng lên DingTalk, mỗi tháng một lần, không cần gửi liên tục ngay khi có (chuyên gia, 2026-12-04). File quan trọng gồm 3 loại: báo cáo doanh số tháng đã chốt, file đối soát ads, invoice Facebook. Khi báo cáo tháng được chốt, hệ thống tự gửi cả 3 lên DingTalk; gửi lỗi thì báo người phụ trách triển khai (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** ngày 03/12 báo cáo doanh số tháng 11 được chốt; hệ thống tự gửi lên DingTalk: báo cáo doanh số tháng 11, file đối soát ads tháng 11, invoice Facebook tháng 11. Trong tháng 11 không gửi gì. Nếu lần gửi ngày 03/12 lỗi, người phụ trách triển khai nhận báo.

## 6. Vai trò và quyền
Chưa có.

## 7. Thông báo
Gửi file lên DingTalk lỗi: báo người phụ trách triển khai (QT-02).

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Báo cáo (`reporting`) | Báo cáo gửi lên DingTalk để lưu | Báo cáo tháng gửi công ty mẹ |
| Dữ liệu sàn (`marketplace-data`) | File báo cáo từ sàn đang lưu trên DingTalk | File Excel Shopee |

## 9. Số liệu và báo cáo
Chưa có.

## 10. Câu hỏi chưa trả lời
- [ ] Kết nối phần mềm kho Seven Seas để làm gì (lấy tồn kho, đơn xuất nhập…)?
- [ ] Lark dùng vào việc gì, kết nối để làm gì?
