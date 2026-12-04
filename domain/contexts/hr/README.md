# Nhân sự & đào tạo

> Trạng thái: Nháp (đang phỏng vấn) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Các chức năng cơ bản của phòng Nhân sự (F-18): chấm công, đơn từ, tuyển dụng. Mức ưu tiên: Phải có, nhưng chưa ưu tiên cao; chỉ cần nghiệp vụ cơ bản trước. Ai dùng: tất cả phòng ban.

Hiện tại (theo lời chuyên gia): công ty chấm công trên DingTalk.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Đơn từ | `HrRequest` | Giấy xin phép của nhân viên gửi duyệt: nghỉ phép, đi muộn/về sớm, làm thêm giờ, công tác, quên chấm công | Chưa có | Brief, đề nghị thanh toán |

## 3. Đối tượng
### Chấm công
- **Là gì:** ghi nhận nhân viên có mặt ở công ty.
- **Cách làm:** đơn giản: đến công ty bấm nút "Chấm công". Có thể làm theo mẫu chấm công của một hệ thống ERP phổ biến bất kỳ (chuyên gia để tuỳ).
- **Thông tin cần lưu, giờ làm, cách tính đi muộn:** Chưa có.

### Đơn từ (`HrRequest`)
- **Các loại:** đơn nghỉ phép, đơn đi muộn/về sớm, đơn làm thêm giờ, đơn công tác, đơn quên chấm công.
- **Ai duyệt:** đơn nghỉ phép do quản lý trực tiếp và Nhân sự duyệt (vùng Duyệt). Các loại khác: Chưa có.

## 4. Vòng đời / trạng thái
Đơn từ đi theo cơ chế duyệt chung ở vùng Duyệt (`approval`). Chi tiết riêng: Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Chấm công bằng một nút bấm khi đến công ty
- **Thì:** nhân viên đến công ty bấm "Chấm công". Làm đơn giản, có thể theo mẫu chấm công của ERP phổ biến.
- **Ví dụ (giả định):** 08:25 ngày 03/12, nhân viên Vận hành tới công ty, mở hệ thống bấm "Chấm công" → hệ thống ghi giờ vào 08:25.
- **Chưa rõ:** có chấm công lúc về không; giờ làm chuẩn; đi muộn tính từ mấy phút; có kiểm tra đang ở công ty không (vị trí, mạng wifi).

## 6. Vai trò và quyền
Chưa có

## 7. Thông báo
Chưa có

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Duyệt dùng chung (`approval`) | Đơn từ đi theo cơ chế duyệt; nghỉ phép do quản lý trực tiếp và Nhân sự duyệt | |
| Tổ chức (`organization`) | Nhân viên mới, nghỉ việc, chuyển phòng | |

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [ ] Ai duyệt các đơn ngoài nghỉ phép?
- [ ] Giờ làm, quy định đi muộn, chấm công lúc về?
- [ ] Tuyển dụng cần làm gì?
