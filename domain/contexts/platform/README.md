# Hạ tầng & bảo mật

> Trạng thái: Nháp | Người cung cấp: chuyên gia nghiệp vụ | Cập nhật: 2026-12-04

## 1. Mục đích
Giữ hệ thống chạy ổn, an toàn và không tốn chi phí ngoài kiểm soát: server riêng, backup hằng ngày (F-28), kho mật khẩu cho tài khoản shop (F-29), trần chi phí AI hằng tháng (F-30).

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Ngân sách AI | `AiBudget` | Mức chi tối đa cho AI trong một tháng, có báo ngưỡng; Ban giám đốc có thể duyệt mở thêm | Chưa có số thật | Ngân sách phòng ban (`DepartmentBudget`) |

## 3. Đối tượng
Chưa có.

## 4. Vòng đời / trạng thái
Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Báo ngưỡng chi tiêu AI
- **Khi:** chi phí AI trong tháng tăng lên.
- **Nếu:** chạm các mức ngưỡng đã đặt.
- **Thì:** hệ thống báo ngưỡng ở 4 mức: **80%, 90%, 95%, 100%** ngân sách tháng. Người nhận: Ban giám đốc (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Từ 90%:** hạn chế AI chuyên nghiệp: chỉ Ban giám đốc còn dùng; người khác tạm chỉ dùng mức Đơn giản (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Chạm 100%:** tắt AI chuyên nghiệp; mức Đơn giản vẫn dùng. Ban giám đốc duyệt mở thêm ngân sách (QT-02) thì AI chuyên nghiệp chạy lại.
- **Ví dụ (giả định):** ngân sách AI tháng 12 là 5.000.000đ. Dùng 4.000.000đ (80%): báo lần 1. 4.500.000đ (90%): báo lần 2; trưởng phòng Marketing không còn dùng được AI chuyên nghiệp, CEO vẫn dùng được. 4.750.000đ (95%): báo lần 3. 5.000.000đ (100%): báo lần 4, tắt AI chuyên nghiệp.

### QT-02: Ban giám đốc duyệt mở thêm ngân sách AI
- **Khi:** tháng đó nhiều chiến dịch, làm việc nhiều hơn, cần dùng AI nhiều hơn.
- **Thì:** Ban giám đốc được duyệt mở thêm ngân sách AI cho tháng đó.
- **Ví dụ (giả định):** tháng 11 có chiến dịch 11.11, ngân sách AI 5.000.000đ sắp hết; CEO duyệt mở thêm 2.000.000đ.

### QT-03: Quyền dùng AI chuyên nghiệp theo phân quyền
- **Khi:** người dùng muốn chọn AI chuyên nghiệp (xem vùng `ai-assistant` QT-09).
- **Thì:** chỉ người được phân quyền mới dùng được. Ban giám đốc cấp quyền cho từng người; trưởng phòng chỉ cấp cho người trong phòng mình (agent đề xuất, chuyên gia đồng ý 2026-12-04). Mặc định ai có: Chưa có.
- **Ví dụ (giả định):** nhân viên chưa được cấp quyền thì không thấy nút AI chuyên nghiệp.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Ban giám đốc | Duyệt mở thêm ngân sách AI; cấp quyền AI chuyên nghiệp cho từng người | Chưa có |
| Trưởng phòng | Cấp quyền AI chuyên nghiệp cho người trong phòng mình | Không cấp cho người phòng khác |

## 7. Thông báo
Báo ngưỡng chi tiêu AI ở 80%, 90%, 95%, 100% (QT-01), gửi Ban giám đốc.

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Trợ lý AI (`ai-assistant`) | Chi phí AI phát sinh từ trợ lý; quyền AI chuyên nghiệp | Bấm AI chuyên nghiệp tốn nhiều hơn |
| Tổ chức (`organization`) | Phân quyền AI chuyên nghiệp | Chưa có |

## 9. Số liệu và báo cáo
Chưa có.

## 10. Câu hỏi chưa trả lời
- [ ] Ngân sách AI mỗi tháng bao nhiêu tiền?
- [ ] Mặc định ai có quyền AI chuyên nghiệp?
- [ ] F-28 server riêng, backup; F-29 kho mật khẩu: chưa hỏi.
