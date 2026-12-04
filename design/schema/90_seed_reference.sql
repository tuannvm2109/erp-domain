-- =============================================================================
-- 90_seed_reference.sql — Dữ liệu danh mục ban đầu (không phải dữ liệu thật của người dùng)
-- Mọi giá trị ở đây là cấu hình, sửa được sau. Nguồn: các vùng trong domain/.
-- =============================================================================

-- ---------------- Phòng ban ----------------
-- 10 phòng trong overview + Video, Booking KOL/KOC (phòng riêng) + Nhân sự (có trong mọi quy tắc
-- nhưng chưa có trong danh sách 10 phòng — xem open-questions) + Ban Giám đốc.
INSERT INTO core.department (code, name) VALUES
    ('EXECUTIVE',            'Ban Giám đốc'),
    ('MARKETING',            'Marketing'),
    ('ACCOUNTING',           'Kế toán'),
    ('OPERATIONS',           'Vận hành'),
    ('CONTENT',              'Nội dung (Content)'),
    ('DESIGN',               'Thiết kế'),
    ('LIVE',                 'Phát trực tiếp'),
    ('SUPPLY_CHAIN',         'Chuỗi cung ứng'),
    ('BUSINESS_DEVELOPMENT', 'Phát triển kinh doanh (B2B)'),
    ('WAREHOUSE',            'Kho'),
    ('CUSTOMER_SERVICE',     'Chăm sóc khách hàng'),
    ('VIDEO',                'Video'),
    ('KOL_BOOKING',          'Booking KOL/KOC'),
    ('HR',                   'Nhân sự');

-- Kênh con → phòng xử lý cảnh báo kênh (reporting QT-15). other/product_card = NV Vận hành của shop.
INSERT INTO core.subchannel_owner (subchannel, department_id)
SELECT s.sub, d.id FROM (VALUES ('live','LIVE'), ('video','VIDEO'), ('affiliate','KOL_BOOKING')) s(sub, dept)
JOIN core.department d ON d.code = s.dept;
INSERT INTO core.subchannel_owner (subchannel, department_id) VALUES ('product_card', NULL), ('other', NULL);

-- ---------------- Cấu hình (các con số "agent đề xuất") ----------------
INSERT INTO core.setting (key, value, description) VALUES
    ('access.transfer_carryover_days',   '30',      'Tổ chức QT-03: giữ quyền cũ khi chuyển phòng'),
    ('approval.default_due_days',        '15',      'Duyệt QT-06: hạn duyệt toàn bộ đơn'),
    ('approval.expiry_warning_days',     '3',       'Duyệt mục 7: báo trước khi tự huỷ'),
    ('approval.due_resets_on_resubmit',  'false',   'Duyệt QT-06: chưa rõ — tạm tính tiếp từ lần gửi đầu'),
    ('task.due_reminder_days',           '1',       'Công việc mục 7: báo trước hạn chót'),
    ('sync.daily_time',                  '"07:30"', 'Dữ liệu sàn QT-01'),
    ('sync.retry_interval_minutes',      '30',      'Dữ liệu sàn QT-02'),
    ('sync.max_retries',                 '3',       'Dữ liệu sàn QT-02'),
    ('ads.sync_interval_minutes',        '60',      'Quảng cáo QT-01: lấy theo giờ'),
    ('inventory.sync_time',              '"07:00"', 'Kết nối QT-03: lấy tồn kho mỗi sáng'),
    ('sales.incident_due_time',          '"12:00"', 'Báo cáo QT-04'),
    ('nmv.settle_days',                  '15',      'metrics.md: đơn coi là ngừng điều chỉnh sau N ngày kể từ hoàn tất (chưa rõ)'),
    ('orders.resync_days',               '60',      'data-contract.md: cập nhật lại đơn N ngày gần nhất'),
    ('daily_summary.send_time',          '"08:30"', 'F-09 tóm tắt sáng'),
    ('ai.monthly_cap_vnd',               '10000000','Hạ tầng QT-07'),
    ('ai.alert_thresholds_pct',          '[80, 90, 95, 100]', 'Hạ tầng QT-01'),
    ('ai.restrict_professional_from_pct','90',      'Hạ tầng QT-01: từ 90% chỉ BGĐ dùng AI chuyên nghiệp'),
    ('backup.retention_days',            '30',      'Hạ tầng QT-04');

-- ---------------- Lịch ngày sale (QT-03): ngày đôi ±1, năm 2026–2027 ----------------
INSERT INTO sales.sale_calendar (calendar_date, reason)
SELECT d + off, m || '.' || m || CASE off WHEN -1 THEN ' (-1)' WHEN 1 THEN ' (+1)' ELSE '' END
FROM generate_series(2026, 2027) y,
     generate_series(1, 12) m,
     LATERAL (SELECT make_date(y, m, m) AS d) dd,
     (VALUES (-1), (0), (1)) o(off)
ON CONFLICT DO NOTHING;

-- ---------------- Loại ấn phẩm, tiêu chí KPI ----------------
INSERT INTO content.asset_type (code, name) VALUES
    ('video', 'Video'), ('product_photo', 'Ảnh sản phẩm'), ('banner', 'Banner'),
    ('article', 'Bài viết'), ('livestream', 'Livestream');

INSERT INTO kpi.criterion (code, name, actual_source, unit) VALUES
    ('SALES_GMV',     'Doanh số GMV',               'auto_sales',  'vnd'),
    ('SALES_NMV',     'Doanh số NMV',               'auto_sales',  'vnd'),
    ('ADS_ROAS',      'ROAS',                       'auto_ads',    'ratio'),
    ('ADS_COST',      'Chi phí quảng cáo',          'auto_ads',    'vnd'),
    ('TASKS_ON_TIME', 'Việc hoàn thành đúng hạn',   'auto_tasks',  'count'),
    ('BRIEFS_DONE',   'Ấn phẩm hoàn thành (brief)', 'auto_briefs', 'count'),
    ('CUSTOM',        'Tiêu chí khác (tự đặt tên)', 'manual',      'count');

-- ---------------- Loại đơn duyệt ----------------
INSERT INTO approval.request_type (code, name, owning_module, flow_kind, first_approver_rule, self_approvable) VALUES
    ('POST',               'Bài viết',                         'content', 'free',  'requester_choice', true),
    ('MEDIA',              'Ấn phẩm / order media (bản cuối)', 'content', 'free',  'requester_choice', true),
    ('MARKETING_PLAN',     'Plan marketing',                   'content', 'free',  'requester_choice', false),
    ('AD_BUDGET_INCREASE', 'Vượt ngân sách quảng cáo',         'ads',     'money', 'requester_choice', false),
    ('GIFT_SLIP',          'Phiếu quà tặng',                   'finance', 'money', 'requester_choice', false),
    ('PAYMENT',            'Đề nghị thanh toán',               'finance', 'money', 'requester_choice', false),
    ('ADVANCE',            'Tạm ứng',                          'finance', 'money', 'requester_choice', false),
    ('LEAVE',              'Đơn nghỉ phép',                    'hr',      'free',  'direct_manager',   false),
    ('LATE_EARLY',         'Đơn đi muộn / về sớm',             'hr',      'free',  'direct_manager',   false),
    ('OVERTIME',           'Đơn làm thêm giờ',                 'hr',      'free',  'direct_manager',   false),
    ('BUSINESS_TRIP',      'Đơn công tác',                     'hr',      'free',  'direct_manager',   false),
    ('MISSED_CHECKIN',     'Đơn quên chấm công',               'hr',      'free',  'direct_manager',   false);

-- Luồng tiền: sau người duyệt đầu là KTT → CFO → CEO (Duyệt QT-02). Đơn từ: sau quản lý trực tiếp là Nhân sự.
INSERT INTO approval.request_type_fixed_step (request_type_code, step_order, approver_kind, approver_role)
SELECT t.code, s.ord, 'role', s.role
FROM approval.request_type t
CROSS JOIN (VALUES (1, 'CHIEF_ACCOUNTANT'), (2, 'CFO'), (3, 'CEO')) s(ord, role)
WHERE t.flow_kind = 'money';
INSERT INTO approval.request_type_fixed_step (request_type_code, step_order, approver_kind, approver_role)
SELECT code, 1, 'role', 'HR' FROM approval.request_type WHERE owning_module = 'hr';

-- ---------------- Vùng quyền & quyền (design/permissions.md) ----------------
INSERT INTO access.permission_area (code, name, sort_order) VALUES
    ('ORG', 'Tổ chức & tài khoản', 10), ('PAYROLL', 'Lương', 15), ('APPROVAL', 'Duyệt', 20),
    ('TASK', 'Công việc', 30), ('CONTENT', 'Marketing & nội dung', 40), ('DOCS', 'Tài liệu', 50),
    ('SALES_DATA', 'Dữ liệu sàn', 60), ('REPORT', 'Báo cáo bán hàng', 70), ('INVENTORY', 'Kho', 80),
    ('B2B', 'B2B', 85), ('ADS', 'Quảng cáo', 90), ('KPI', 'KPI', 100), ('HR', 'Nhân sự', 110),
    ('FINANCE', 'Thu chi', 120), ('COMM', 'Thông báo', 130), ('AI', 'Trợ lý AI', 140),
    ('VAULT', 'Kho mật khẩu', 150), ('SYSTEM', 'Hệ thống', 160);

INSERT INTO access.permission (code, area_code, name, allowed_scopes, is_sensitive) VALUES
    ('ORG.VIEW_DIRECTORY',        'ORG',       'Xem danh bạ nhân viên, phòng ban',            '{all}', false),
    ('ORG.MANAGE_ACCOUNTS',       'ORG',       'Tạo, sửa, khoá, mở lại tài khoản',            '{all}', true),
    ('ORG.ASSIGN_BRAND',          'ORG',       'Giao brand/shop cho nhân viên',               '{department,all}', false),
    ('ORG.GRANT_PERMISSIONS',     'ORG',       'Bật/tắt quyền, chia sẻ quyền',                '{department,all}', true),
    ('ORG.VIEW_ORG_REPORTS',      'ORG',       'Xem ai phụ trách gì, ai có quyền gì',         '{department,all}', false),
    ('PAYROLL.VIEW',              'PAYROLL',   'Xem phiếu lương',                             '{own,all}', true),
    ('PAYROLL.IMPORT',            'PAYROLL',   'Nhập phiếu lương',                            '{all}', true),
    ('APPROVAL.SELF_APPROVE_POST',  'APPROVAL','Tự duyệt bài viết',                           '{own}', false),
    ('APPROVAL.SELF_APPROVE_MEDIA', 'APPROVAL','Tự duyệt ấn phẩm',                            '{own}', false),
    ('APPROVAL.SELF_APPROVE_ADS',   'APPROVAL','Tự duyệt thay đổi ads (không gồm vượt ngân sách)', '{own}', false),
    ('APPROVAL.VIEW_STATS',       'APPROVAL',  'Xem số liệu duyệt',                           '{department,all}', false),
    ('TASK.CREATE',               'TASK',      'Tạo và giao việc',                            '{own}', false),
    ('TASK.VIEW',                 'TASK',      'Xem việc',                                    '{own,department,brand,all}', false),
    ('TASK.MANAGE',               'TASK',      'Tạm dừng, huỷ, đóng việc trễ hạn, dời hạn',   '{department,all}', false),
    ('CONTENT.SUBMIT_BRIEF',      'CONTENT',   'Gửi brief / order media',                     '{own}', false),
    ('CONTENT.HANDLE_BRIEF',      'CONTENT',   'Nhận và làm brief',                           '{department}', false),
    ('CONTENT.MANAGE_BRIEFS',     'CONTENT',   'Huỷ brief, xếp lịch quay',                    '{department}', false),
    ('DOCS.VIEW_ASSETS',          'DOCS',      'Xem link ấn phẩm',                            '{all}', false),
    ('DOCS.MANAGE_ASSETS',        'DOCS',      'Thêm, sửa, xoá link ấn phẩm',                 '{all}', false),
    ('DOCS.MANAGE_KNOWLEDGE',     'DOCS',      'Đưa tài liệu nội bộ (SOP, phí sàn...)',       '{department,all}', false),
    ('DOCS.USE_TEMPLATES',        'DOCS',      'Tạo văn bản theo biểu mẫu',                   '{all}', false),
    ('SALES_DATA.REFRESH',        'SALES_DATA','Bấm cập nhật dữ liệu sàn',                    '{all}', false),
    ('SALES_DATA.FIX_SYNC',       'SALES_DATA','Xử lý lỗi đồng bộ, nhập file Excel từ sàn',   '{brand,all}', false),
    ('SALES_DATA.RECONCILE',      'SALES_DATA','Thống nhất dữ liệu (thay số nhập tay)',       '{all}', false),
    ('SALES_DATA.EDIT',           'SALES_DATA','Sửa dữ liệu đồng bộ (bắt buộc ghi lý do)',    '{all}', true),
    ('REPORT.VIEW_SALES',         'REPORT',    'Xem báo cáo bán hàng mọi brand',              '{all}', false),
    ('REPORT.EDIT_THRESHOLDS',    'REPORT',    'Sửa ngưỡng cảnh báo',                         '{all}', false),
    ('REPORT.MANAGE_TARGETS',     'REPORT',    'Nhập target tháng',                           '{all}', false),
    ('REPORT.CLOSE_MONTH',        'REPORT',    'Chốt báo cáo tháng',                          '{all}', false),
    ('INVENTORY.VIEW',            'INVENTORY', 'Xem báo cáo tồn kho',                         '{all}', false),
    ('INVENTORY.REFRESH',         'INVENTORY', 'Lấy tồn kho ngay',                            '{all}', false),
    ('B2B.VIEW_REPORT',           'B2B',       'Xem báo cáo B2B',                             '{all}', false),
    ('B2B.IMPORT_SALES',          'B2B',       'Nhập số bán B2B',                             '{all}', false),
    ('ADS.VIEW_COSTS',            'ADS',       'Xem chi phí quảng cáo',                       '{brand,all}', false),
    ('ADS.ASSIGN_CAMPAIGN_BRAND', 'ADS',       'Gán brand cho chiến dịch chưa gán',           '{all}', false),
    ('ADS.REQUEST_BUDGET_INCREASE','ADS',      'Gửi yêu cầu vượt ngân sách',                  '{brand}', false),
    ('ADS.SET_AGENT_CAP',         'ADS',       'Đặt trần chi/ngày cho Agent AI',              '{all}', false),
    ('ADS.EDIT_HOURLY_THRESHOLDS','ADS',       'Sửa ngưỡng cảnh báo ads theo giờ',            '{all}', false),
    ('ADS.MANAGE_GMV_MAX',        'ADS',       'Bật chế độ tự động, duyệt gợi ý GMV Max',     '{brand}', false),
    ('KPI.VIEW',                  'KPI',       'Xem KPI',                                     '{own,department,all}', false),
    ('KPI.MANAGE',                'KPI',       'Đặt, sửa KPI; nhập số thực tế',               '{department}', false),
    ('HR.CHECK_IN',               'HR',        'Chấm công',                                   '{own}', false),
    ('HR.VIEW_TIMESHEET',         'HR',        'Xem bảng công',                               '{own,department,all}', false),
    ('HR.MANAGE_TIMESHEET',       'HR',        'Cài giờ làm, chốt và xuất bảng công',         '{all}', false),
    ('HR.VIEW_CANDIDATES',        'HR',        'Xem hồ sơ ứng viên',                          '{department,all}', false),
    ('HR.MANAGE_CANDIDATES',      'HR',        'Lưu hồ sơ ứng viên',                          '{all}', false),
    ('FINANCE.CREATE_REQUEST',    'FINANCE',   'Tạo đề nghị thanh toán / tạm ứng',            '{own}', false),
    ('FINANCE.VIEW_REQUESTS',     'FINANCE',   'Xem thu chi, tạm ứng',                        '{own,department,all}', true),
    ('FINANCE.PROCESS_PAYMENT',   'FINANCE',   'Xác nhận đã chi, hoàn ứng',                   '{all}', true),
    ('COMM.POST_ANNOUNCEMENT',    'COMM',      'Đăng bảng tin',                               '{all}', false),
    ('AI.USE',                    'AI',        'Dùng trợ lý AI mức Đơn giản',                 '{own}', false),
    ('AI.USE_PROFESSIONAL',       'AI',        'Dùng AI chuyên nghiệp',                       '{own}', false),
    ('AI.VIEW_QUERY_LOG',         'AI',        'Xem nhật ký câu hỏi AI',                      '{all}', true),
    ('AI.MANAGE_BUDGET',          'AI',        'Mở thêm ngân sách AI',                        '{all}', true),
    ('VAULT.VIEW_CREDENTIAL',     'VAULT',     'Xem mật khẩu shop',                           '{brand,department,all}', true),
    ('VAULT.EDIT_CREDENTIAL',     'VAULT',     'Thêm, sửa mật khẩu shop',                     '{brand,all}', true),
    ('SYSTEM.MANAGE_SETTINGS',    'SYSTEM',    'Sửa cấu hình hệ thống',                       '{all}', true),
    ('SYSTEM.MANAGE_CATALOG',     'SYSTEM',    'Quản lý danh mục brand, shop, tài khoản ads', '{all}', false);

INSERT INTO access.role_default_permission (subject, permission_code, scope) VALUES
    -- mọi nhân viên đã kích hoạt
    ('EMPLOYEE', 'ORG.VIEW_DIRECTORY', 'all'), ('EMPLOYEE', 'PAYROLL.VIEW', 'own'),
    ('EMPLOYEE', 'TASK.CREATE', 'own'), ('EMPLOYEE', 'TASK.VIEW', 'department'),
    ('EMPLOYEE', 'CONTENT.SUBMIT_BRIEF', 'own'), ('EMPLOYEE', 'DOCS.VIEW_ASSETS', 'all'),
    ('EMPLOYEE', 'REPORT.VIEW_SALES', 'all'), ('EMPLOYEE', 'KPI.VIEW', 'own'),
    ('EMPLOYEE', 'HR.CHECK_IN', 'own'), ('EMPLOYEE', 'HR.VIEW_TIMESHEET', 'own'),
    ('EMPLOYEE', 'FINANCE.CREATE_REQUEST', 'own'), ('EMPLOYEE', 'FINANCE.VIEW_REQUESTS', 'own'),
    ('EMPLOYEE', 'AI.USE', 'own'),
    -- theo brand được giao
    ('BRAND_OWNER', 'TASK.VIEW', 'brand'), ('BRAND_OWNER', 'VAULT.VIEW_CREDENTIAL', 'brand'),
    ('BRAND_OWNER', 'VAULT.EDIT_CREDENTIAL', 'brand'), ('BRAND_OWNER', 'ADS.VIEW_COSTS', 'brand'),
    ('BRAND_ADS_RUNNER', 'ADS.VIEW_COSTS', 'brand'), ('BRAND_ADS_RUNNER', 'ADS.REQUEST_BUDGET_INCREASE', 'brand'),
    ('BRAND_ADS_RUNNER', 'ADS.MANAGE_GMV_MAX', 'brand'), ('BRAND_ADS_RUNNER', 'TASK.VIEW', 'brand'),
    -- quản lý
    ('DEPT_HEAD', 'ORG.ASSIGN_BRAND', 'department'), ('DEPT_HEAD', 'ORG.GRANT_PERMISSIONS', 'department'),
    ('DEPT_HEAD', 'ORG.VIEW_ORG_REPORTS', 'department'), ('DEPT_HEAD', 'APPROVAL.VIEW_STATS', 'department'),
    ('DEPT_HEAD', 'TASK.MANAGE', 'department'), ('DEPT_HEAD', 'DOCS.MANAGE_ASSETS', 'all'),
    ('DEPT_HEAD', 'DOCS.MANAGE_KNOWLEDGE', 'department'), ('DEPT_HEAD', 'SALES_DATA.REFRESH', 'all'),
    ('DEPT_HEAD', 'INVENTORY.VIEW', 'all'), ('DEPT_HEAD', 'B2B.VIEW_REPORT', 'all'),
    ('DEPT_HEAD', 'KPI.VIEW', 'department'), ('DEPT_HEAD', 'KPI.MANAGE', 'department'),
    ('DEPT_HEAD', 'HR.VIEW_TIMESHEET', 'department'), ('DEPT_HEAD', 'HR.VIEW_CANDIDATES', 'department'),
    ('DEPT_HEAD', 'FINANCE.VIEW_REQUESTS', 'department'), ('DEPT_HEAD', 'AI.USE_PROFESSIONAL', 'own'),
    ('DEPT_HEAD', 'VAULT.VIEW_CREDENTIAL', 'department'), ('DEPT_HEAD', 'TASK.VIEW', 'department'),
    ('TEAM_MANAGER', 'ORG.ASSIGN_BRAND', 'department'), ('TEAM_MANAGER', 'ORG.GRANT_PERMISSIONS', 'department'),
    ('TEAM_MANAGER', 'TASK.MANAGE', 'department'), ('TEAM_MANAGER', 'SALES_DATA.REFRESH', 'all'),
    ('TEAM_MANAGER', 'KPI.VIEW', 'department'), ('TEAM_MANAGER', 'KPI.MANAGE', 'department'),
    ('TEAM_MANAGER', 'HR.VIEW_TIMESHEET', 'department'),
    -- trưởng phòng cụ thể
    ('DEPT_HEAD:OPERATIONS', 'REPORT.EDIT_THRESHOLDS', 'all'), ('DEPT_HEAD:OPERATIONS', 'REPORT.MANAGE_TARGETS', 'all'),
    ('DEPT_HEAD:OPERATIONS', 'REPORT.CLOSE_MONTH', 'all'), ('DEPT_HEAD:OPERATIONS', 'ADS.EDIT_HOURLY_THRESHOLDS', 'all'),
    ('DEPT_HEAD:OPERATIONS', 'VAULT.EDIT_CREDENTIAL', 'all'), ('DEPT_HEAD:OPERATIONS', 'SYSTEM.MANAGE_CATALOG', 'all'),
    ('DEPT_HEAD:OPERATIONS', 'SALES_DATA.RECONCILE', 'all'),
    ('DEPT_HEAD:MARKETING', 'ADS.SET_AGENT_CAP', 'all'), ('DEPT_HEAD:MARKETING', 'ADS.VIEW_COSTS', 'all'),
    ('DEPT_HEAD:VIDEO', 'CONTENT.MANAGE_BRIEFS', 'department'),
    -- theo phòng
    ('DEPT:VIDEO', 'CONTENT.HANDLE_BRIEF', 'department'), ('DEPT:DESIGN', 'CONTENT.HANDLE_BRIEF', 'department'),
    ('DEPT:VIDEO', 'DOCS.MANAGE_ASSETS', 'all'), ('DEPT:DESIGN', 'DOCS.MANAGE_ASSETS', 'all'),
    ('DEPT:WAREHOUSE', 'INVENTORY.VIEW', 'all'), ('DEPT:WAREHOUSE', 'INVENTORY.REFRESH', 'all'),
    ('DEPT:SUPPLY_CHAIN', 'INVENTORY.REFRESH', 'all'),
    ('DEPT:BUSINESS_DEVELOPMENT', 'B2B.VIEW_REPORT', 'all'), ('DEPT:BUSINESS_DEVELOPMENT', 'B2B.IMPORT_SALES', 'all'),
    ('DEPT:OPERATIONS', 'ADS.VIEW_COSTS', 'all'), ('DEPT:OPERATIONS', 'ADS.ASSIGN_CAMPAIGN_BRAND', 'all'),
    ('DEPT:OPERATIONS', 'DOCS.USE_TEMPLATES', 'all'), ('DEPT:MARKETING', 'ADS.VIEW_COSTS', 'all'),
    -- vai trò đặc biệt
    ('ROLE:BOARD', 'ORG.GRANT_PERMISSIONS', 'all'), ('ROLE:BOARD', 'ORG.VIEW_ORG_REPORTS', 'all'),
    ('ROLE:BOARD', 'PAYROLL.VIEW', 'all'), ('ROLE:BOARD', 'APPROVAL.VIEW_STATS', 'all'),
    ('ROLE:BOARD', 'TASK.VIEW', 'all'), ('ROLE:BOARD', 'TASK.MANAGE', 'all'), ('ROLE:BOARD', 'SALES_DATA.REFRESH', 'all'),
    ('ROLE:BOARD', 'INVENTORY.VIEW', 'all'), ('ROLE:BOARD', 'B2B.VIEW_REPORT', 'all'), ('ROLE:BOARD', 'ADS.VIEW_COSTS', 'all'),
    ('ROLE:BOARD', 'KPI.VIEW', 'all'), ('ROLE:BOARD', 'FINANCE.VIEW_REQUESTS', 'all'),
    ('ROLE:BOARD', 'COMM.POST_ANNOUNCEMENT', 'all'), ('ROLE:BOARD', 'AI.USE_PROFESSIONAL', 'own'),
    ('ROLE:BOARD', 'AI.VIEW_QUERY_LOG', 'all'), ('ROLE:BOARD', 'AI.MANAGE_BUDGET', 'all'),
    ('ROLE:BOARD', 'VAULT.VIEW_CREDENTIAL', 'all'),
    ('ROLE:CEO', 'SALES_DATA.EDIT', 'all'),
    ('ROLE:HR', 'ORG.MANAGE_ACCOUNTS', 'all'), ('ROLE:HR', 'ORG.GRANT_PERMISSIONS', 'all'),
    ('ROLE:HR', 'ORG.VIEW_ORG_REPORTS', 'all'), ('ROLE:HR', 'PAYROLL.VIEW', 'all'), ('ROLE:HR', 'PAYROLL.IMPORT', 'all'),
    ('ROLE:HR', 'HR.VIEW_TIMESHEET', 'all'), ('ROLE:HR', 'HR.MANAGE_TIMESHEET', 'all'),
    ('ROLE:HR', 'HR.VIEW_CANDIDATES', 'all'), ('ROLE:HR', 'HR.MANAGE_CANDIDATES', 'all'),
    ('ROLE:HR', 'COMM.POST_ANNOUNCEMENT', 'all'),
    ('ROLE:ACCOUNTANT', 'PAYROLL.VIEW', 'all'), ('ROLE:ACCOUNTANT', 'FINANCE.VIEW_REQUESTS', 'all'),
    ('ROLE:ACCOUNTANT', 'FINANCE.PROCESS_PAYMENT', 'all'), ('ROLE:ACCOUNTANT', 'ADS.VIEW_COSTS', 'all'),
    ('ROLE:CHIEF_ACCOUNTANT', 'PAYROLL.VIEW', 'all'), ('ROLE:CHIEF_ACCOUNTANT', 'FINANCE.VIEW_REQUESTS', 'all'),
    ('ROLE:CHIEF_ACCOUNTANT', 'ADS.VIEW_COSTS', 'all'),
    ('ROLE:SYSTEM_ADMIN', 'SALES_DATA.FIX_SYNC', 'all'), ('ROLE:SYSTEM_ADMIN', 'SALES_DATA.RECONCILE', 'all'),
    ('ROLE:SYSTEM_ADMIN', 'SALES_DATA.EDIT', 'all'), ('ROLE:SYSTEM_ADMIN', 'REPORT.EDIT_THRESHOLDS', 'all'),
    ('ROLE:SYSTEM_ADMIN', 'ADS.EDIT_HOURLY_THRESHOLDS', 'all'), ('ROLE:SYSTEM_ADMIN', 'SYSTEM.MANAGE_SETTINGS', 'all'),
    ('ROLE:SYSTEM_ADMIN', 'SYSTEM.MANAGE_CATALOG', 'all');
