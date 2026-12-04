# KPI & mục tiêu

> Trạng thái: Nháp (đã đủ các bước; QT-03, QT-04 và quyền do agent đề xuất, chuyên gia đồng ý 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Đặt và theo dõi KPI theo tháng, mục tiêu năm/tháng (F-17). Mức ưu tiên: Phải có, nhưng chưa ưu tiên cao; chỉ cần nghiệp vụ cơ bản trước. Ai dùng: tất cả phòng ban.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Tiêu chí KPI | `KpiCriterion` | Một chỉ tiêu đặt sẵn để đo KPI; tiêu chí không dùng thì để trống hoặc bằng 0 | Chưa có | Target tháng (mục tiêu doanh số brand/shop) |

## 3. Đối tượng
### KPI của nhân viên
- **Là gì:** các tiêu chí KPI của một nhân viên trong một tháng.
- **Thông tin cần lưu:** tháng, nhân viên, giá trị KPI cho từng tiêu chí lớn đặt sẵn (QT-03); tiêu chí không dùng thì để trống hoặc bằng 0; số thực tế; % đạt.
- **Ai tạo / sửa:** quản lý cấp cao và trưởng nhóm; đặt trước đầu tháng, sửa được trong tháng. **Ai xem:** nhân viên xem KPI của mình; quản lý xem KPI nhóm mình; Ban Giám đốc xem hết. **Ai xoá:** Chưa có.

## 4. Vòng đời / trạng thái
Chưa có

## 5. Quy tắc nghiệp vụ
### QT-01: KPI do quản lý chốt với nhân viên, chọn từ tiêu chí đặt sẵn
- **Thì:** quản lý cấp cao và trưởng nhóm chốt KPI với nhân viên nội bộ của họ. Hệ thống có sẵn một số tiêu chí KPI; tiêu chí nào không dùng thì để trống hoặc bằng 0.
- **Ví dụ (giả định):** tháng 12, Quản lý nhóm Vận hành chốt KPI cho nhân viên phụ trách Anker: tiêu chí "doanh số brand" = 8 tỷ, "số video làm xong" = để trống (không dùng).
- **Mức chi tiết:** chỉ đặt KPI theo tiêu chí lớn, chưa cần chi tiết.
- **Danh sách tiêu chí và cách lấy số:** QT-03.

### QT-02: KPI tạm thời không ảnh hưởng lương thưởng
- **Thì:** hiện KPI không gắn với lương thưởng, vì công ty chưa thống nhất được phần này. Hệ thống không tính tiền thưởng từ KPI.
- **Ví dụ (giả định):** nhân viên Vận hành đạt 120% KPI doanh số tháng 12 → hệ thống hiện 120%, không tính thưởng.
- **Ghi chú:** khi công ty chốt cách gắn KPI với lương thưởng thì cần phỏng vấn lại (liên quan vùng Nhân sự, Thu chi).

### QT-03: Tiêu chí lớn đặt sẵn và cách lấy số thực tế
(Agent đề xuất, chuyên gia đồng ý.)
- **Tiêu chí lớn:**

  | Tiêu chí | Số thực tế lấy từ |
  |---|---|
  | Doanh số (GMV, NMV) | Tự động, vùng Dữ liệu sàn / Dashboard & báo cáo |
  | Hiệu quả quảng cáo (ROAS, chi phí) | Tự động, vùng Quảng cáo |
  | Việc hoàn thành đúng hạn | Tự động, vùng Công việc |
  | Ấn phẩm hoàn thành (brief) | Tự động, vùng Marketing & nội dung |
  | Tiêu chí khác (quản lý tự đặt tên) | Trưởng nhóm nhập tay |

- **Ví dụ (giả định):** KPI tháng 12 của nhân viên Vận hành phụ trách Anker: doanh số GMV 8 tỷ. Cuối tháng hệ thống tự lấy GMV Anker 7,2 tỷ → đạt 90%. Tiêu chí khác "số buổi livestream hỗ trợ" = 10, trưởng nhóm nhập 8 → 80%.

### QT-04: Chỉ hiện % đạt, không chấm điểm
(Agent đề xuất, chuyên gia đồng ý.)
- **Thì:** mỗi tiêu chí hiện % đạt = số thực tế / KPI. Không chấm điểm, không tính tổng điểm. Tiêu chí để trống hoặc bằng 0 thì không tính %.
- **Ví dụ (giả định):** KPI số brief hoàn thành = 20, thực tế 25 → 125%. Tiêu chí ROAS để trống → không hiện %.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Nhân viên | Xem KPI của mình | Sửa KPI |
| Trưởng nhóm, quản lý cấp cao | Đặt, sửa KPI nhóm mình; nhập số thực tế cho tiêu chí khác; xem KPI nhóm mình | Xem KPI nhóm khác |
| Ban Giám đốc | Xem KPI mọi người | |

## 7. Thông báo
Chưa có

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Dashboard & báo cáo (`reporting`) | Target tháng của brand/shop (QT-19) | |

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [x] Danh sách tiêu chí KPI lớn đặt sẵn? → QT-03.
- [x] Số thực tế lấy thế nào? → Tự động từ các vùng; tiêu chí khác trưởng nhóm nhập tay (QT-03).
- [x] Mục tiêu năm (F-17) có cần nhập riêng không, hay cộng từ các tháng? → Không nhập riêng; hệ thống tự cộng từ 12 tháng (agent đề xuất, chuyên gia đồng ý 2026-12-04). Ví dụ (giả định): mục tiêu doanh số 12 tháng của Anker mỗi tháng 8 tỷ → mục tiêu năm 96 tỷ.
- [x] KPI có ảnh hưởng lương thưởng không? → Tạm thời không (QT-02).
