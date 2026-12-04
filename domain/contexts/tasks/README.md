# Công việc & dự án

> Trạng thái: Nháp (đang phỏng vấn) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Giao và theo dõi việc giữa các phòng ban ngay trên hệ thống (F-15: giao việc, dự án, kanban), để không còn cảnh "việc ai người nấy làm, không biết việc của nhau" và sót tin nhắn. Mức ưu tiên: Phải có, nhưng chưa ưu tiên cao; chỉ cần nghiệp vụ cơ bản trước. Ai dùng: tất cả phòng ban.

Hiện tại (theo lời chuyên gia): giao việc giữa các phòng chủ yếu bằng miệng hoặc chat Zalo.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Việc | `Task` | Một đầu việc được giao cho một người, có hạn chót | Làm banner Anker cho Sale 12.12 (ví dụ) | Việc đang chờ bạn (OQ-001) |

## 3. Đối tượng
### Việc (`Task`)
- **Là gì:** một đầu việc giao cho một người.
- **Thông tin cần lưu:**

  | Thông tin | Ý nghĩa | Bắt buộc? | Ví dụ |
  |---|---|---|---|
  | Tên việc | | Chưa rõ | Làm banner Anker Sale 12.12 |
  | Người giao | | Chưa rõ | Nhân viên Vận hành phụ trách Anker |
  | Người nhận | | Chưa rõ | Nhân viên Thiết kế |
  | Hạn chót | | Chưa rõ | 08/12/2026 |
  | Brand | | Chưa rõ | Anker |
  | File đính kèm | | Chưa rõ | Link Google Drive |
  | Mức ưu tiên | | Chưa rõ | Cao |

- **Ai tạo:** người nhận việc tự tạo (khi được giao bằng miệng), hoặc cấp trên tạo.
- **Ai sửa / ai xem / ai xoá:** Chưa có.

## 4. Vòng đời / trạng thái
Chưa có

## 5. Quy tắc nghiệp vụ
### QT-01: Người nhận hoặc cấp trên tạo việc
- **Thì:** việc giao bằng miệng thì người nhận tự tạo việc trên hệ thống; cấp trên cũng có thể tự tạo việc rồi giao.
- **Ví dụ (giả định):** sáng 02/12 Trưởng phòng Vận hành dặn miệng nhân viên Thiết kế làm banner Anker Sale 12.12, hạn 08/12. Nhân viên Thiết kế tự tạo việc, ghi người giao là Trưởng phòng Vận hành. Hoặc Trưởng phòng Vận hành tự tạo việc và giao cho nhân viên Thiết kế.
- **Chưa rõ:** nhân viên có được tạo việc giao cho người phòng khác không; người giao có được báo khi người nhận tự tạo việc không.

### QT-02: Làm xong không cần duyệt kết quả
- **Thì:** việc làm xong thì đóng, không cần người giao duyệt kết quả.
- **Ví dụ (giả định):** nhân viên Thiết kế nộp banner ngày 07/12, chuyển việc sang Xong; việc đóng luôn.
- **Ghi chú:** danh sách tính năng F-15 ghi "duyệt kết quả"; chuyên gia nói có thể không cần.

## 6. Vai trò và quyền
Chưa có

## 7. Thông báo
Chưa có

## 8. Liên quan tới vùng khác
Chưa có

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [ ] Các trạng thái (cột kanban) của một việc?
- [ ] Quá hạn thì sao, báo ai?
- [ ] "Dự án" khác "việc" thế nào?
