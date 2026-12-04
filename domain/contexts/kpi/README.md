# KPI & mục tiêu

> Trạng thái: Nháp (đang phỏng vấn) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Đặt và theo dõi KPI theo tháng, mục tiêu năm/tháng (F-17). Mức ưu tiên: Phải có, nhưng chưa ưu tiên cao; chỉ cần nghiệp vụ cơ bản trước. Ai dùng: tất cả phòng ban.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Tiêu chí KPI | `KpiCriterion` | Một chỉ tiêu đặt sẵn để đo KPI; tiêu chí không dùng thì để trống hoặc bằng 0 | Chưa có | Target tháng (mục tiêu doanh số brand/shop) |

## 3. Đối tượng
### KPI của nhân viên
- **Là gì:** các tiêu chí KPI của một nhân viên trong một tháng.
- **Thông tin cần lưu:** chọn từ danh sách tiêu chí đặt sẵn; tiêu chí không dùng thì để trống hoặc bằng 0. Danh sách tiêu chí: Chưa có.
- **Ai tạo:** quản lý cấp cao và trưởng nhóm chốt với nhân viên trong nhóm mình. **Ai sửa / xem / xoá:** Chưa có.

## 4. Vòng đời / trạng thái
Chưa có

## 5. Quy tắc nghiệp vụ
### QT-01: KPI do quản lý chốt với nhân viên, chọn từ tiêu chí đặt sẵn
- **Thì:** quản lý cấp cao và trưởng nhóm chốt KPI với nhân viên nội bộ của họ. Hệ thống có sẵn một số tiêu chí KPI; tiêu chí nào không dùng thì để trống hoặc bằng 0.
- **Ví dụ (giả định):** tháng 12, Quản lý nhóm Vận hành chốt KPI cho nhân viên phụ trách Anker: tiêu chí "doanh số brand" = 8 tỷ, "số video làm xong" = để trống (không dùng).
- **Mức chi tiết:** chỉ đặt KPI theo tiêu chí lớn, chưa cần chi tiết.
- **Chưa rõ:** danh sách tiêu chí lớn; số liệu thực tế lấy tự động hay nhập tay.

### QT-02: KPI tạm thời không ảnh hưởng lương thưởng
- **Thì:** hiện KPI không gắn với lương thưởng, vì công ty chưa thống nhất được phần này. Hệ thống không tính tiền thưởng từ KPI.
- **Ví dụ (giả định):** nhân viên Vận hành đạt 120% KPI doanh số tháng 12 → hệ thống hiện 120%, không tính thưởng.
- **Ghi chú:** khi công ty chốt cách gắn KPI với lương thưởng thì cần phỏng vấn lại (liên quan vùng Nhân sự, Thu chi).

## 6. Vai trò và quyền
Chưa có

## 7. Thông báo
Chưa có

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Dashboard & báo cáo (`reporting`) | Target tháng của brand/shop (QT-19) | |

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [ ] Danh sách tiêu chí KPI lớn đặt sẵn?
- [ ] Số liệu thực tế lấy tự động hay nhập tay; ai chấm cuối tháng?
- [x] KPI có ảnh hưởng lương thưởng không? → Tạm thời không (QT-02).
