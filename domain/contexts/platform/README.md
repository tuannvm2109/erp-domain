# Hạ tầng & bảo mật

> Trạng thái: Nháp | Người cung cấp: chuyên gia nghiệp vụ | Cập nhật: 2026-12-04

## 1. Mục đích
Giữ hệ thống chạy ổn, an toàn và không tốn chi phí ngoài kiểm soát: server riêng, backup hằng ngày (F-28), kho mật khẩu cho tài khoản shop (F-29), trần chi phí AI hằng tháng (F-30).

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Bản sao lưu | `Backup` | Bản chép toàn bộ dữ liệu hệ thống, tự tạo mỗi đêm, giữ 30 ngày gần nhất | Bản sao lưu đêm 03/12 | Chưa có |
| Kho mật khẩu | `PasswordVault` | Nơi cất tài khoản và mật khẩu shop trên các sàn, thay cho Google Sheet; xem theo phân quyền, có ghi lại ai xem | Mật khẩu shop Shopee của một brand | Chưa có |
| Ngân sách AI | `AiBudget` | Mức chi tối đa cho AI trong một tháng, có báo ngưỡng; Ban giám đốc có thể duyệt mở thêm. Trần hiện tại: 10.000.000đ/tháng | Trần 10.000.000đ/tháng | Ngân sách phòng ban (`DepartmentBudget`) |

## 3. Đối tượng
- Mục mật khẩu (`ShopCredential`): shop (`shop`), tên đăng nhập (`username`), mật khẩu (`password`). Các thông tin khác: Chưa có.
- Lịch sử xem mật khẩu (`CredentialViewLog`): ai xem (`viewedBy`), xem mục nào (`credential`), lúc nào (`viewedAt`).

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

### QT-07: Mức trần ngân sách AI
- **Thì:** ngân sách AI tối đa **10.000.000đ/tháng** cho cả công ty (chuyên gia chốt 2026-12-04). Chuyên gia thấy 5–10 triệu là hợp lý; lấy 10 triệu làm trần. Hiệu quả AI mang lại chưa đo được; dev có thể ước tính chi phí thực tế để điều chỉnh sau.
- **Ví dụ:** trần 10.000.000đ: chạm 8.000.000đ (80%) báo lần 1; 9.000.000đ (90%) hạn chế AI chuyên nghiệp; 10.000.000đ (100%) tắt AI chuyên nghiệp (theo QT-01).

### QT-02: Ban giám đốc duyệt mở thêm ngân sách AI
- **Khi:** tháng đó nhiều chiến dịch, làm việc nhiều hơn, cần dùng AI nhiều hơn.
- **Thì:** Ban giám đốc được duyệt mở thêm ngân sách AI cho tháng đó.
- **Ví dụ (giả định):** tháng 11 có chiến dịch 11.11, ngân sách AI 5.000.000đ sắp hết; CEO duyệt mở thêm 2.000.000đ.

### QT-03: Quyền dùng AI chuyên nghiệp theo phân quyền
- **Khi:** người dùng muốn chọn AI chuyên nghiệp (xem vùng `ai-assistant` QT-09).
- **Thì:** chỉ người được phân quyền mới dùng được. Ban giám đốc cấp quyền cho từng người; trưởng phòng chỉ cấp cho người trong phòng mình (agent đề xuất, chuyên gia đồng ý 2026-12-04). Mặc định có sẵn: Ban giám đốc và các trưởng phòng; người khác phải được cấp (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** nhân viên chưa được cấp quyền thì không thấy nút AI chuyên nghiệp. Trưởng phòng Marketing mới vào hệ thống đã dùng được ngay.

### QT-04: Sao lưu dữ liệu hằng đêm
- **Khi:** mỗi đêm.
- **Thì:** hệ thống tự sao lưu toàn bộ dữ liệu một lần, giữ 30 bản gần nhất (30 ngày), bản cũ hơn tự xoá. Hệ thống chạy trên server riêng của Eroc (thuê hay tự đặt: Chưa có). Sao lưu lỗi thì báo người phụ trách triển khai (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** ngày 04/12 còn các bản từ 05/11 đến 03/12; đêm 04/12 tạo bản mới, bản 05/11 bị xoá. Đêm 05/12 sao lưu lỗi: sáng ra người phụ trách triển khai nhận báo lỗi.

### QT-05: Ai xem được mật khẩu shop
- **Khi:** có người mở mật khẩu shop trong kho mật khẩu.
- **Thì:** nhân viên phụ trách shop nào xem được mật khẩu shop đó; trưởng phòng xem được mật khẩu các shop trong phòng mình; Ban giám đốc xem tất cả. Mỗi lần xem, hệ thống ghi lại ai xem, lúc nào (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** nhân viên A phụ trách brand X (Shopee, TikTok Shop) xem được mật khẩu 2 shop đó, không xem được shop brand Y của nhân viên B. Trưởng phòng Vận hành xem được cả hai. Ngày 04/12 lúc 9:15 A mở mật khẩu shop Shopee brand X: lịch sử ghi "A, shop Shopee brand X, 04/12 9:15".

### QT-06: Ai được thêm/sửa mật khẩu shop
- **Khi:** cần thêm hoặc đổi mật khẩu một shop trong kho mật khẩu.
- **Thì:** nhân viên Vận hành phụ trách shop đó và trưởng phòng Vận hành được thêm/sửa. Đổi xong, hệ thống báo cho những người đang xem được mật khẩu shop đó (nhân viên phụ trách, trưởng phòng, Ban giám đốc) (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** nhân viên A phụ trách shop Shopee brand X đổi mật khẩu shop đó được; nhân viên B (brand Y) thì không. Trưởng phòng Vận hành đổi được cả hai. Ngày 04/12 A đổi mật khẩu shop Shopee brand X: A, trưởng phòng Vận hành và Ban giám đốc nhận báo.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Ban giám đốc | Duyệt mở thêm ngân sách AI; cấp quyền AI chuyên nghiệp cho từng người; xem mọi mật khẩu shop | Chưa có |
| Trưởng phòng | Cấp quyền AI chuyên nghiệp cho người trong phòng mình; xem mật khẩu shop trong phòng mình | Không cấp quyền/xem mật khẩu của phòng khác |
| Nhân viên | Xem mật khẩu shop mình phụ trách | Không xem shop người khác phụ trách |
| Người phụ trách triển khai | Nhận báo khi sao lưu lỗi | Chưa có |

## 7. Thông báo
Báo ngưỡng chi tiêu AI ở 80%, 90%, 95%, 100% (QT-01), gửi Ban giám đốc.
Sao lưu lỗi: báo người phụ trách triển khai (QT-04).
Đổi mật khẩu shop: báo những người xem được mật khẩu shop đó (QT-06).

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Trợ lý AI (`ai-assistant`) | Chi phí AI phát sinh từ trợ lý; quyền AI chuyên nghiệp | Bấm AI chuyên nghiệp tốn nhiều hơn |
| Tổ chức (`organization`) | Phân quyền AI chuyên nghiệp; ai phụ trách shop/brand nào quyết định ai xem mật khẩu | Nhân viên phụ trách brand X xem mật khẩu shop brand X |

## 9. Số liệu và báo cáo
Chưa có.

## 10. Câu hỏi chưa trả lời
- [x] Ngân sách AI mỗi tháng bao nhiêu tiền? → Trần 10.000.000đ/tháng (QT-07); dev có thể ước tính chi phí để điều chỉnh.
- [x] Mặc định ai có quyền AI chuyên nghiệp? → Ban giám đốc và các trưởng phòng (QT-03).
- [ ] Server riêng: thuê hay tự đặt tại công ty? → Chuyên gia chưa quyết, chuyển dev đề xuất (OQ-007).
- [x] Ai được thêm/sửa mật khẩu shop trong kho? → Nhân viên Vận hành phụ trách shop và trưởng phòng (QT-06).
- [x] Đổi mật khẩu shop thì có cần báo ai không? → Báo những người xem được mật khẩu shop đó (QT-06).
