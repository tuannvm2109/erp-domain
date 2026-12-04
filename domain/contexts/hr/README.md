# Nhân sự & đào tạo

> Trạng thái: Nháp (chấm công, đơn từ, bảng công: agent đề xuất, chuyên gia đồng ý 2026-12-04; hồ sơ ứng viên: chuyên gia đồng ý 2026-12-04; đào tạo: để sau) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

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
- **Thông tin cần lưu:** nhân viên, ngày, giờ vào, giờ ra. Giờ làm chuẩn và số phút muộn cho phép do Nhân sự cài (QT-01).

### Bảng công tháng
- **Là gì:** tổng hợp chấm công và đơn từ đã duyệt của từng nhân viên trong tháng.
- **Ai xem:** Nhân sự xem tất cả; nhân viên xem của mình; quản lý xem nhóm mình.
- **Chốt:** cuối tháng Nhân sự chốt và xuất ra để tính lương. Lương vẫn tính ngoài hệ thống. Phiếu lương chưa đưa vào hệ thống ở bản đầu; khi hệ thống ổn mới thêm (chuyên gia, 2026-12-04, OQ-010).

### Hồ sơ ứng viên (agent đề xuất, chuyên gia đồng ý 2026-12-04)
- **Là gì:** lưu hồ sơ từng người tham gia tuyển dụng. Chỉ cần đơn giản.
- **Thông tin cần lưu (đề xuất):** họ tên, vị trí ứng tuyển, số điện thoại, email, link CV (Google Drive), ngày phỏng vấn, kết quả (Đang xét / Đạt / Không đạt), ghi chú.
- **Ai tạo, xem (đề xuất):** Nhân sự tạo; Nhân sự và trưởng phòng cần tuyển xem.

### Đơn từ (`HrRequest`)
- **Các loại:** đơn nghỉ phép, đơn đi muộn/về sớm, đơn làm thêm giờ, đơn công tác, đơn quên chấm công.
- **Ai duyệt:** cả 5 loại đều do quản lý trực tiếp rồi Nhân sự duyệt, giống đơn nghỉ phép (QT-02).

## 4. Vòng đời / trạng thái
Đơn từ đi theo cơ chế duyệt chung ở vùng Duyệt (`approval`). Chi tiết riêng: Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Chấm công bằng một nút bấm khi đến công ty
- **Thì:** nhân viên đến công ty bấm "Chấm công". Làm đơn giản, có thể theo mẫu chấm công của ERP phổ biến.
- **Chi tiết (agent đề xuất, chuyên gia đồng ý):**
  - Bấm "Chấm công vào" khi đến, "Chấm công ra" khi về.
  - Chỉ bấm được khi đang dùng wifi công ty.
  - Giờ làm chuẩn và số phút đi muộn cho phép do Nhân sự cài.
  - Quên bấm thì làm đơn quên chấm công.
- **Ví dụ (giả định):** Nhân sự cài giờ làm 08:30–17:30, muộn quá 5 phút tính đi muộn. Ngày 03/12 nhân viên bấm vào lúc 08:33 → đúng giờ; ngày 04/12 bấm lúc 08:40 → đi muộn 10 phút.

### QT-02: Đơn từ do quản lý trực tiếp rồi Nhân sự duyệt; duyệt xong bảng công tự sửa
(Agent đề xuất, chuyên gia đồng ý.)
- **Thì:** 5 loại đơn đều do quản lý trực tiếp duyệt trước, rồi Nhân sự. Đơn được duyệt thì bảng công tự sửa theo.
- **Ví dụ (giả định):** ngày 05/12 nhân viên quên bấm chấm công vào; làm đơn quên chấm công, quản lý trực tiếp và Nhân sự duyệt → ngày 05/12 tính đủ công.

### QT-03: Tuyển dụng chỉ lưu hồ sơ ứng viên
- **Thì:** tuyển dụng làm đơn giản: lưu hồ sơ của từng người tham gia tuyển dụng theo một mẫu. Không cần quy trình phức tạp.
- **Ví dụ (giả định):** Nhân sự lưu hồ sơ "Nguyễn Văn A – ứng tuyển nhân viên Vận hành – phỏng vấn 10/12 – Đạt".
- **Mẫu hồ sơ:** theo mục 3 (chuyên gia đồng ý 2026-12-04).

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Nhân viên | Chấm công; gửi đơn từ; xem bảng công của mình | |
| Quản lý trực tiếp | Duyệt đơn từ cấp 1; xem bảng công nhóm mình | |
| Nhân sự | Duyệt đơn từ cấp 2; cài giờ làm; xem, chốt, xuất bảng công; lưu hồ sơ ứng viên | |

## 7. Thông báo
Theo cơ chế duyệt chung (vùng Duyệt). Riêng: Chưa có.

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Duyệt dùng chung (`approval`) | Đơn từ đi theo cơ chế duyệt; nghỉ phép do quản lý trực tiếp và Nhân sự duyệt | |
| Tổ chức (`organization`) | Nhân viên mới, nghỉ việc, chuyển phòng | |

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [x] Ai duyệt các đơn ngoài nghỉ phép? → Quản lý trực tiếp rồi Nhân sự (QT-02).
- [x] Giờ làm, đi muộn, chấm công lúc về? → QT-01.
- [x] Tuyển dụng cần làm gì? → Chỉ lưu hồ sơ ứng viên (QT-03).
- [x] Mẫu hồ sơ ứng viên: xác nhận đề xuất ở mục 3. → Chuyên gia đồng ý 2026-12-04 (mục 3).
- [x] Đào tạo (khoá học bắt buộc…) có cần không? → Chưa cần, để sau vì tốn thời gian làm (chuyên gia, 2026-12-04).
