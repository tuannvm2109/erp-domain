# Phân quyền

Nguồn nghiệp vụ: `organization` QT-01, QT-03..QT-08, QT-10; các mục "Vai trò và quyền" của từng vùng.
Danh mục đầy đủ (18 vùng quyền, 58 quyền, 111 quyền mặc định) ở `schema/90_seed_reference.sql` — đó là **cấu hình**, sửa không cần code.

## 1. Mô hình

```
Quyền hiệu lực của 1 người  =  quyền mặc định theo vai trò   ∪   quyền được bật thêm (còn hạn, chưa thu hồi)

Mỗi quyền = mã quyền + phạm vi:
  own         chỉ thứ của mình
  department  trong phòng mình (hoặc phòng ghi ở scope_ref_id)
  brand       các brand mình được giao (hoặc brand ở scope_ref_id)
  all         toàn công ty
```

**Vai trò (subject) được suy ra tự động**, không ai phải gán tay:

| Subject | Lấy từ |
|---|---|
| `EMPLOYEE` | mọi nhân viên đang làm **và đã được kích hoạt** |
| `DEPT:<phòng>` | phòng của nhân viên |
| `DEPT_HEAD`, `DEPT_HEAD:<phòng>` | `core.department.head_employee_id` (một người có thể trưởng nhiều phòng) |
| `TEAM_MANAGER` | `core.team.manager_employee_id` |
| `ROLE:<vai trò>` | `core.employee_role`: CEO, CFO, BOARD, DIRECTOR_B2B, DIRECTOR_OPS, CHIEF_ACCOUNTANT, ACCOUNTANT, HR, SYSTEM_ADMIN |
| `BRAND_OWNER`, `BRAND_ADS_RUNNER` | `core.brand_assignment` còn hiệu lực, phạm vi là brand đó |

View `access.v_effective_permission` tính ra quyền hiệu lực (đã chạy thử trong `99_smoke_test.sql`).

## 2. Các quy tắc nghiệp vụ được mô hình thế nào

| Quy tắc | Cách làm |
|---|---|
| QT-01 tài khoản mới chỉ xem bảng tin | Chưa có dòng `access.employee_activation` → không thuộc subject nào → không có quyền. Bảng tin mở cho mọi người đăng nhập |
| QT-02 nghỉ việc thì khoá | `employee.status='locked'` → view bỏ qua toàn bộ quyền |
| QT-03 chuyển phòng giữ quyền cũ 30 ngày | Khi chuyển phòng, hệ thống chép quyền mặc định của phòng cũ thành `permission_grant` với `source='transfer_carryover'`, `expires_at = +30 ngày` (setting). Gia hạn = sửa `expires_at`; tắt sớm = `revoked_at` |
| QT-04 ai cũng xem báo cáo bán hàng | `EMPLOYEE → REPORT.VIEW_SALES (all)` |
| QT-05 lương bảo mật | `PAYROLL.VIEW`: `EMPLOYEE (own)`, HR / Kế toán / KTT / BGĐ `(all)`. Trưởng bộ phận không có |
| QT-06 thu chi chỉ người liên quan | `FINANCE.VIEW_REQUESTS`: own / department (trưởng phòng) / all (Kế toán, BGĐ) |
| QT-07 sửa dữ liệu đồng bộ | `SALES_DATA.EDIT` chỉ `ROLE:SYSTEM_ADMIN` và `ROLE:CEO`; CEO cấp thêm cho trưởng phòng được (VD chỉ số video). Mọi lần sửa bắt buộc ghi `reason` vào `core.audit_log` và báo người phụ trách triển khai |
| QT-08 chỉ sửa thứ mình tạo khi chưa duyệt | Kiểm ở tầng ứng dụng: `created_by = mình AND chưa có approval.request ở trạng thái approved` |
| QT-10 quản lý bật/tắt, cấp trên chia sẻ chéo phòng | Quyền `ORG.GRANT_PERMISSIONS`: trưởng phòng/quản lý nhóm `(department)` chỉ cấp cho người trong phòng; BGĐ, HR `(all)` cấp cho bất kỳ ai, ghi `source='cross_department_share'` |

**Quy tắc khi cấp quyền:** người cấp chỉ cấp được quyền mà chính mình đang có, với phạm vi không rộng hơn của mình. Quyền `is_sensitive` (lương, thu chi, sửa dữ liệu đồng bộ, kho mật khẩu, cấu hình) chỉ BGĐ / HR / người phụ trách triển khai cấp.

## 3. Danh mục vùng quyền

| Vùng quyền | Quyền | Mặc định có |
|---|---|---|
| Tổ chức `ORG` | VIEW_DIRECTORY, MANAGE_ACCOUNTS, ASSIGN_BRAND, GRANT_PERMISSIONS, VIEW_ORG_REPORTS | Mọi người xem danh bạ; HR quản lý tài khoản; trưởng phòng/quản lý nhóm giao brand, cấp quyền trong phòng |
| Lương `PAYROLL` | VIEW, IMPORT | Mình (own); HR, Kế toán, KTT, BGĐ (all); HR nhập |
| Duyệt `APPROVAL` | SELF_APPROVE_POST / MEDIA / ADS, VIEW_STATS | Tự duyệt: không ai mặc định, quản lý bật cho từng người |
| Công việc `TASK` | CREATE, VIEW, MANAGE | Mọi người tạo việc, xem việc phòng mình + brand mình; trưởng phòng quản lý; BGĐ xem hết |
| Marketing & nội dung `CONTENT` | SUBMIT_BRIEF, HANDLE_BRIEF, MANAGE_BRIEFS | Mọi người gửi brief; phòng Video, Thiết kế nhận làm; TP Video huỷ, xếp lịch |
| Tài liệu `DOCS` | VIEW_ASSETS, MANAGE_ASSETS, MANAGE_KNOWLEDGE, USE_TEMPLATES | Mọi người xem; Video, Thiết kế, trưởng phòng thêm/sửa/xoá link |
| Dữ liệu sàn `SALES_DATA` | REFRESH, FIX_SYNC, RECONCILE, EDIT | Quản lý, BGĐ bấm cập nhật; người phụ trách triển khai xử lý lỗi (cấp thêm cho quản lý) |
| Báo cáo `REPORT` | VIEW_SALES, EDIT_THRESHOLDS, MANAGE_TARGETS, CLOSE_MONTH | Mọi người xem; TP Vận hành sửa ngưỡng, nhập target |
| Kho `INVENTORY` | VIEW, REFRESH | Trưởng phòng, BGĐ, phòng Kho |
| B2B `B2B` | VIEW_REPORT, IMPORT_SALES | Phòng B2B, trưởng phòng |
| Quảng cáo `ADS` | VIEW_COSTS, ASSIGN_CAMPAIGN_BRAND, REQUEST_BUDGET_INCREASE, SET_AGENT_CAP, EDIT_HOURLY_THRESHOLDS, MANAGE_GMV_MAX | Marketing, Vận hành, Kế toán, BGĐ xem; người chạy ads của brand gửi vượt ngân sách và bật GMV Max tự động; TP Marketing đặt trần Agent |
| KPI `KPI` | VIEW, MANAGE | Mình; trưởng phòng/quản lý nhóm đặt KPI nhóm; BGĐ xem hết |
| Nhân sự `HR` | CHECK_IN, VIEW_TIMESHEET, MANAGE_TIMESHEET, VIEW_CANDIDATES, MANAGE_CANDIDATES | Mọi người chấm công, xem công mình; HR quản lý |
| Thu chi `FINANCE` | CREATE_REQUEST, VIEW_REQUESTS, PROCESS_PAYMENT | Theo QT-06; Kế toán xác nhận đã chi |
| Thông báo `COMM` | POST_ANNOUNCEMENT | HR, BGĐ |
| Trợ lý AI `AI` | USE, USE_PROFESSIONAL, VIEW_QUERY_LOG, MANAGE_BUDGET | Mọi người mức Đơn giản; trưởng phòng, BGĐ dùng AI chuyên nghiệp; BGĐ xem nhật ký, mở ngân sách |
| Kho mật khẩu `VAULT` | VIEW_CREDENTIAL, EDIT_CREDENTIAL | NV phụ trách shop (brand); trưởng phòng (department); BGĐ xem hết; TP Vận hành sửa hết |
| Hệ thống `SYSTEM` | MANAGE_SETTINGS, MANAGE_CATALOG | Người phụ trách triển khai; TP Vận hành quản lý danh mục brand/shop |

## 4. Trợ lý AI và quyền

Mọi công cụ dữ liệu đưa cho Claude đều gọi Backend API **bằng danh tính người hỏi**, nên trợ lý không bao giờ thấy nhiều
hơn người đó (ai-assistant QT-05). Thêm một lớp lọc theo mức bảo mật: `secret` chỉ BGĐ; `department` chỉ người trong phòng sở hữu, trưởng phòng đó, BGĐ.

## 5. Chưa chắc (đã ghi open-questions)

- "Cấp cao hơn" chia sẻ quyền chéo phòng: mình đặt **trưởng bộ phận chỉ cấp trong phòng; BGĐ và HR cấp chéo phòng**. Ví dụ trong QT-10 (TP Kho tích quyền cho NV Vận hành) lại gợi ý trưởng phòng cũng chia chéo được.
- ai-assistant QT-05 ví dụ "nhân viên hỏi doanh số brand khác thì bị chặn" mâu thuẫn với organization QT-04 "ai cũng xem báo cáo mọi brand". Thiết kế đang theo QT-04.
- BGĐ có xem được mọi đơn duyệt không (approval QT-08 chưa rõ) → chưa cấp.
