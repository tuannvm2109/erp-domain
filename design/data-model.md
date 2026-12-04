# Mô hình dữ liệu

DDL đầy đủ ở [schema/](schema/). File này giải thích cấu trúc và các lựa chọn.

## 1. Schema theo vùng nghiệp vụ

| Schema | File | Vùng nghiệp vụ | Bảng chính |
|---|---|---|---|
| `core` | 00_core.sql | organization, marketplace-data | department, team, employee, employee_role, employment_event, brand, shop, brand_assignment, subchannel_owner, product, setting, audit_log |
| `access` | 01_access.sql, 11_views.sql | organization (QT-10), ai-assistant (mức bảo mật) | permission_area, permission, role_default_permission, permission_grant, employee_activation; view v_effective_permission, v_pending_items |
| `approval` | 02_approval.sql | approval | request_type, request_type_fixed_step, request, step, cc, action, delegation |
| `work` | 03_work.sql | tasks | project, task, task_attachment, task_event |
| `content` | 04_content.sql | marketing-content, documents, ai-assistant (QT-02) | brief, brief_idea, shooting_slot, asset_type, asset_link, document_template, knowledge_document |
| `raw` | 05_raw.sql | marketplace-data, advertising, integrations | sync_run, manual_import_batch, marketplace_order(+item), shop_daily, shop_daily_subchannel, shop_hourly, content_performance_daily, marketplace_product, wallet_transaction, ads_daily, ads_hourly, ads_creative_daily, inventory_snapshot, warehouse_document(+line), b2b_sale |
| `sales` | 06_sales.sql | reporting | sale_calendar, threshold_set, shop_daily_metric, alert, monthly_target, monthly_forecast, daily_brief, monthly_report |
| `ads` | 07_ads.sql | advertising | ad_account, campaign_brand, budget, budget_change, agent_daily_cap, hourly_threshold, hourly_alert, gmv_max_mode, gmv_max_suggestion |
| `kpi`, `hr` | 08_people.sql | kpi, hr | criterion, employee_kpi(+item); work_schedule, attendance, hr_request, timesheet, payslip, candidate |
| `finance` | 09_finance.sql | finance (để sau) | money_request, money_request_document, advance_settlement, department_budget |
| `comm`, `ai`, `platform`, `integration` | 10_system.sql | communication, ai-assistant, platform, integrations | notification, announcement; query_log, monthly_budget, budget_extension, draft; shop_credential, credential_access_log, backup_run; zalo_target, outbound_message, dingtalk_monthly_upload |

`warehouse` không có schema riêng: bản đầu chỉ đọc tồn kho và phiếu nhập/xuất từ Seven Seas (`raw.inventory_snapshot`, `raw.warehouse_document`).

## 2. Sơ đồ quan hệ phần lõi

```mermaid
erDiagram
    DEPARTMENT ||--o{ EMPLOYEE : "thuộc"
    DEPARTMENT ||--o{ TEAM : "có"
    EMPLOYEE ||--o{ EMPLOYEE_ROLE : "giữ vai trò"
    EMPLOYEE ||--o{ BRAND_ASSIGNMENT : "phụ trách"
    BRAND ||--o{ SHOP : "có"
    BRAND ||--o{ BRAND_ASSIGNMENT : ""
    EMPLOYEE ||--o{ PERMISSION_GRANT : "được cấp"
    PERMISSION ||--o{ PERMISSION_GRANT : ""
    PERMISSION_AREA ||--o{ PERMISSION : "gồm"

    APPROVAL_REQUEST_TYPE ||--o{ APPROVAL_REQUEST : ""
    APPROVAL_REQUEST ||--o{ APPROVAL_STEP : "các bước"
    APPROVAL_REQUEST ||--o{ APPROVAL_ACTION : "nhật ký"
    APPROVAL_REQUEST ||--o{ APPROVAL_CC : ""
    EMPLOYEE ||--o{ APPROVAL_REQUEST : "gửi"

    SHOP ||--o{ RAW_SHOP_DAILY : "số liệu ngày"
    SHOP ||--o{ RAW_MARKETPLACE_ORDER : "đơn"
    AD_ACCOUNT ||--o{ RAW_ADS_DAILY : "chi phí"
    SHOP ||--o{ SALES_SHOP_DAILY_METRIC : "chỉ số"
    SHOP ||--o{ SALES_ALERT : "cảnh báo"
    THRESHOLD_SET ||--o{ SALES_ALERT : "theo ngưỡng"
    BRAND ||--o{ MONTHLY_TARGET : ""
```

Các đối tượng cần duyệt (bài viết/brief, yêu cầu vượt ngân sách, đơn từ, đề nghị thanh toán) đều có cột
`approval_request_id` trỏ sang `approval.request`; ngược lại `approval.request.subject_type/subject_id` trỏ về đối tượng.

## 3. Quy ước

| Quy ước | Chi tiết |
|---|---|
| Khoá chính | `bigint GENERATED ALWAYS AS IDENTITY`. Bảng `raw` dùng khoá tự nhiên (shop + mã đơn, shop + ngày…) để công cụ upsert |
| Tên | `snake_case`, tiếng Anh, khớp cột "Tên trong code" của glossary (`Brief` → `content.brief`, `HrRequest` → `hr.hr_request`) |
| Tiền | `numeric(18,2)`, VND |
| Thời gian | `timestamptz`; ngày nghiệp vụ (`date`) theo giờ Việt Nam |
| Trạng thái | `text` + `CHECK`; mã tiếng Anh, giao diện dịch |
| Tháng | `date` = ngày 1 của tháng, có `CHECK` |
| Xoá | Không xoá cứng: `status='locked'`, `deleted_at`, `revoked_at`; thay đổi quan trọng ghi `core.audit_log` |
| Cấu hình | `core.setting` (key/value jsonb) cho mọi con số có thể đổi |

## 4. Ánh xạ thuật ngữ → bảng

| Thuật ngữ (glossary) | Bảng |
|---|---|
| Nhân viên `Employee`, Quản lý trực tiếp `directManager` | `core.employee` (`direct_manager_id`) |
| Trưởng bộ phận `DepartmentHead` | `core.department.head_employee_id` |
| Quản lý nhóm `TeamManager` | `core.team.manager_employee_id` |
| Brand, Shop, Nền tảng `SalesChannel` | `core.brand`, `core.shop` (`platform`) |
| Vùng quyền `PermissionArea` | `access.permission_area` |
| Người phụ trách shop `shopOwner` | `core.brand_assignment` (`assignment_role='operations_owner'`) |
| Lỗi đồng bộ `SyncFailed` | `raw.sync_run.status='failed'` |
| Thống nhất dữ liệu `DataReconciliation` | `raw.manual_import_batch.status='reconciled'` |
| Cảnh báo `Alert`, Sự cố `Incident`, Vấn đề cấu trúc `Structural` | `sales.alert` (`kind`) |
| Mốc so sánh `baseline`, Ngày sale `SaleDay` | tính trong job; `sales.sale_calendar` |
| Target tháng `MonthlyTarget` | `sales.monthly_target` |
| Hiểu shop mỗi ngày `ShopDailyView` | màn hình đọc `sales.shop_daily_metric`, `sales.alert`, `raw.shop_hourly` |
| Ngân sách đã duyệt `approvedBudget`, Trần ngân sách `budgetCap` | `ads.budget`, `ads.agent_daily_cap` |
| Việc `Task`, Dự án `Project` | `work.task`, `work.project` |
| Brief, Lịch quay | `content.brief`, `content.shooting_slot` |
| Link ấn phẩm `AssetLink` | `content.asset_link` |
| Tiêu chí KPI `KpiCriterion` | `kpi.criterion` |
| Đơn từ `HrRequest` | `hr.hr_request` |
| Đề nghị thanh toán `PaymentRequest`, Tạm ứng `AdvanceRequest` | `finance.money_request` (`kind`) |
| Bảng tin `Announcement`, Thông báo `Notification` | `comm.announcement`, `comm.notification` |
| Nhật ký câu hỏi `AiQueryLog`, Ngân sách AI `AiBudget` | `ai.query_log`, `ai.monthly_budget` |
| Mức bảo mật `ConfidentialityLevel` | domain `access.confidentiality` |
| Kho mật khẩu `PasswordVault` | `platform.shop_credential` |
| Bản sao lưu `Backup` | `platform.backup_run` |
| Việc đang chờ bạn `PendingItems` | view `access.v_pending_items` |

## 5. Phần còn mỏng (biết trước sẽ sửa)

- **Chưa mô hình hoá** (chuyên gia xếp "Để sau"): chatbot trực đêm F-26, tự chỉnh ngân sách ads F-27, đào tạo/onboarding F-36, nhắn tin nội bộ F-37 (bảng tin thì đã có).

- **Kho, B2B:** chưa biết Seven Seas trả dữ liệu dạng gì; B2B chưa có nguồn số → `raw.b2b_sale` tạm nhập file.
- **Biểu mẫu** (F-32) và biểu mẫu đơn duyệt chép từ DingTalk: mới có chỗ chứa (`content.document_template`, `approval.request_type.form_schema`).
- **Lương:** nghiệp vụ nói lương tính ngoài hệ thống nhưng có quy tắc xem lương → `hr.payslip` dạng nhập file, chờ xác nhận (OQ mới).
- **Thu chi:** để sau, bảng mới ở mức khung.
- **Đơn hàng sàn:** các cột phí lấy theo khả năng của API; chi tiết thật phải xem khi đăng ký API (xem `dev-research/`).
