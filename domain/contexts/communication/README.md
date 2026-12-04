# Thông báo & trao đổi

> Trạng thái: Nháp (bảng tin: agent đề xuất, chuyên gia đồng ý 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Báo cho từng người những việc liên quan tới họ (việc, đơn chờ duyệt, cảnh báo…) và đăng thông báo chung của công ty. Hiện mọi người phải dùng cùng lúc nhiều ứng dụng (Zalo, DingTalk…) nên dễ sót tin. Trước mắt chỉ thông báo trong hệ thống, không gửi nhiều.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Thông báo | `Notification` | Tin hệ thống tự gửi cho một người khi có việc liên quan tới họ | Việc sắp trễ hạn, đơn tới lượt duyệt | Bảng tin |
| Bảng tin | `Announcement` | Nơi đăng thông báo chung cho cả công ty, chủ yếu do Nhân sự đăng | Giả định: lịch nghỉ Tết | Thông báo |

## 3. Đối tượng
### Thông báo
- **Là gì:** tin hệ thống tự gửi. Nội dung từng loại ghi ở mục "Thông báo" của mỗi vùng.
- **Ai xem:** chỉ người nhận.

### Bảng tin
- **Là gì:** bảng đơn giản để Nhân sự ghi những thông báo chung quan trọng.
- **Thông tin cần lưu (đề xuất):** tiêu đề, nội dung, người đăng, ngày đăng, ghim lên đầu hay không.
- **Ai tạo / sửa / xoá:** Nhân sự và BGĐ. **Ai xem:** mọi người trong công ty. Không có bình luận.

## 4. Vòng đời / trạng thái
Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Thông báo chỉ hiện trong hệ thống
- **Khi:** hệ thống cần báo cho ai đó.
- **Thì:** trước mắt chỉ hiện trong hệ thống (web). Không gửi qua Zalo, DingTalk, email. Khi có ứng dụng điện thoại thì báo lên ứng dụng. Không gửi quá nhiều thông báo.
- **Ví dụ (giả định):** việc của nhân viên A còn 1 ngày tới hạn → A thấy thông báo trong hệ thống, không nhận tin Zalo.

### QT-02: Bảng tin đơn giản cho thông báo chung của Nhân sự
- **Khi:** Nhân sự cần báo chung cho cả công ty.
- **Thì:** đăng lên bảng tin; mọi người vào hệ thống đều đọc được.
- **Ví dụ (giả định):** Nhân sự đăng "Lịch nghỉ Tết 2027: từ 26/01 đến 03/02", ghim lên đầu.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Nhân sự, BGĐ | Đăng, sửa, xoá bài trên bảng tin | |
| Mọi người | Xem bảng tin; xem thông báo của mình | Đăng bài, bình luận trên bảng tin |

## 7. Thông báo
Xem QT-01.

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Tất cả các vùng | Mỗi vùng tự định nghĩa ai nhận thông báo, lúc nào | Công việc, Duyệt, Thu chi, Dashboard |
| Nhân sự (`hr`) | Nhân sự đăng bảng tin | QT-02 |

## 9. Số liệu và báo cáo
Chưa có.

## 10. Câu hỏi chưa trả lời
- [ ] Nhắn tin nội bộ trong hệ thống: để sau (chuyên gia, 2026-12-04).
- [x] Bảng tin: chuyên gia đồng ý đề xuất (2026-12-04).
