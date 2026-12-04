# Thu chi

> Trạng thái: Nháp (đang phỏng vấn, mới xong bước 1–3) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Quản lý việc xin tiền trong công ty (đề nghị thanh toán, tạm ứng) và ngân sách của từng phòng. Mọi phòng ban đều dùng. Hiện nay người xin tiền trao đổi miệng với cấp trên để thống nhất nội dung, rồi gửi đơn đi duyệt từng cấp (quy trình duyệt hiện nằm trên DingTalk, xem vùng Duyệt).

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Đề nghị thanh toán | `PaymentRequest` | Đơn xin công ty chi tiền cho một khoản đã được cấp trên đồng ý về nội dung | Chưa có ví dụ thật; giả định: xin 10.000.000đ thuê studio quay | Tạm ứng (chưa làm rõ khác nhau thế nào) |
| Ngân sách phòng ban | `DepartmentBudget` | Số tiền một phòng được chi trong một kỳ | Hiện chưa đặt | Ngân sách đã duyệt (quảng cáo) |

## 3. Đối tượng
### Đề nghị thanh toán
- **Là gì:** đơn xin tiền gửi đi duyệt từng cấp, sau khi đã thống nhất nội dung với trưởng phòng hoặc cấp cao hơn.
- **Thông tin cần lưu:** Chưa có.
- **Ai tạo / ai sửa / ai xem / ai xoá:** người cần chi tiền tạo. Các quyền khác: Chưa có.

### Tạm ứng
Chưa có.

### Ngân sách phòng ban
Hiện chưa đặt ngân sách cho từng phòng (chuyên gia, 2026-12-04).

## 4. Vòng đời / trạng thái
Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Thống nhất nội dung trước, rồi mới gửi đơn
- **Khi:** một nhân viên cần xin tiền.
- **Thì:** trước tiên trao đổi trực tiếp với trưởng phòng hoặc cấp cao hơn để được đồng ý về nội dung và mức tiền. Bước này làm ngoài hệ thống. Đồng ý xong mới gửi đơn lên hệ thống.
- **Ví dụ (giả định):** nhân viên Marketing cần thuê studio quay, trao đổi miệng với trưởng phòng Marketing, thống nhất mức 10.000.000đ. Sau đó mới tạo đề nghị thanh toán 10.000.000đ.

### QT-02: Đơn xin tiền duyệt lần lượt: quản lý → kế toán → CFO → CEO
- **Khi:** đơn xin tiền được gửi.
- **Thì:** duyệt lần lượt từng cấp: cấp quản lý của người xin → kế toán → CFO → CEO. Người sau chỉ duyệt khi người trước đã duyệt.
- **Ví dụ (giả định):** đề nghị thanh toán 10.000.000đ của nhân viên Marketing: trưởng phòng Marketing duyệt → kế toán duyệt → CFO duyệt → CEO duyệt.
- **Ghi chú:** khớp với vùng Duyệt QT-02 (Kế toán trưởng → CFO → CEO), thêm bước cấp quản lý ở đầu.

### QT-03: Số tiền có thể thay đổi trong lúc duyệt
- **Khi:** đơn đang trong quá trình duyệt.
- **Thì:** số tiền có thể được điều chỉnh tăng hoặc giảm so với mức đã chốt ban đầu. Ai được sửa, sửa xong có phải duyệt lại từ đầu không: Chưa có.
- **Ví dụ (giả định):** chốt xin 10.000.000đ, trong lúc duyệt điều chỉnh thành 8.000.000đ hoặc 12.000.000đ.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Nhân viên | Tạo đơn xin tiền | Chưa có |
| Cấp quản lý (trưởng phòng…) | Đồng ý nội dung; duyệt cấp 1 | Chưa có |
| Kế toán | Duyệt cấp 2 | Chưa có |
| CFO | Duyệt cấp 3 | Chưa có |
| CEO | Duyệt cấp cuối | Chưa có |

## 7. Thông báo
Chưa có.

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Duyệt (`approval`) | Dùng luồng duyệt tiền | QT-02 vùng Duyệt |
| Quảng cáo (`advertising`) | Vượt ngân sách quảng cáo cũng đi luồng duyệt tiền | Vùng Quảng cáo QT-04 |

## 9. Số liệu và báo cáo
Chưa có.

## 10. Câu hỏi chưa trả lời
- [ ] "Kế toán" ở bước 2 là Kế toán trưởng hay kế toán viên?
- [ ] Số tiền thay đổi trong lúc duyệt: ai sửa, có phải duyệt lại từ đầu không?
- [ ] Sau khi CEO duyệt: ai chi tiền, chi bằng cách nào, có cần chứng từ (hoá đơn) không?
- [ ] Tạm ứng khác đề nghị thanh toán thế nào (hoàn ứng, quyết toán)?
- [ ] Có đặt ngân sách phòng ban sau này không?
