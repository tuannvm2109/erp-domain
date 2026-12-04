-- =============================================================================
-- 99_smoke_test.sql — Kịch bản chạy thử trên dữ liệu giả, để kiểm tra các bảng nối với nhau đúng.
-- Chạy sau 00..90. Mọi thứ nằm trong transaction và ROLLBACK ở cuối.
-- Dữ liệu dựa trên các ví dụ (giả định) trong domain/.
-- =============================================================================
\set ON_ERROR_STOP on
BEGIN;

-- Nhân viên
INSERT INTO core.employee (full_name, email, phone, department_id, job_title, joined_on)
SELECT v.name, v.email, '0900000000', d.id, v.title, '2025-01-01'
FROM (VALUES
    ('CEO',              'ceo@eroc.test',   'EXECUTIVE',  'CEO'),
    ('CFO',              'cfo@eroc.test',   'EXECUTIVE',  'CFO'),
    ('Kế toán trưởng',   'ktt@eroc.test',   'ACCOUNTING', 'Kế toán trưởng'),
    ('TP Marketing',     'tpmkt@eroc.test', 'MARKETING',  'Trưởng phòng Marketing'),
    ('NV chạy ads',      'ads@eroc.test',   'MARKETING',  'Performance Marketing'),
    ('TP Vận hành',      'tpvh@eroc.test',  'OPERATIONS', 'Trưởng phòng Vận hành'),
    ('NV Vận hành A',    'nva@eroc.test',   'OPERATIONS', 'Nhân viên Vận hành'),
    ('NV Nhân sự',       'hr@eroc.test',    'HR',         'Nhân sự'),
    ('NV Thiết kế',      'design@eroc.test','DESIGN',     'Thiết kế')
) v(name, email, dept, title)
JOIN core.department d ON d.code = v.dept;

CREATE TEMP TABLE emp AS SELECT email, id FROM core.employee;
UPDATE core.department SET head_employee_id = (SELECT id FROM emp WHERE email='tpmkt@eroc.test') WHERE code IN ('MARKETING', 'VIDEO');
UPDATE core.department SET head_employee_id = (SELECT id FROM emp WHERE email='tpvh@eroc.test') WHERE code = 'OPERATIONS';
UPDATE core.department SET head_employee_id = (SELECT id FROM emp WHERE email='ktt@eroc.test') WHERE code = 'ACCOUNTING';
UPDATE core.employee SET direct_manager_id = (SELECT id FROM emp WHERE email='tpvh@eroc.test') WHERE email = 'nva@eroc.test';
UPDATE core.employee SET direct_manager_id = (SELECT id FROM emp WHERE email='tpmkt@eroc.test') WHERE email = 'ads@eroc.test';

INSERT INTO core.employee_role (employee_id, role_code)
SELECT id, r FROM emp JOIN (VALUES ('ceo@eroc.test','CEO'), ('cfo@eroc.test','CFO'), ('ktt@eroc.test','CHIEF_ACCOUNTANT'),
                                   ('hr@eroc.test','HR')) x(e, r) ON x.e = emp.email;
INSERT INTO access.employee_activation (employee_id, activated_by)
SELECT id, (SELECT id FROM emp WHERE email='hr@eroc.test') FROM emp WHERE email <> 'design@eroc.test';  -- NV Thiết kế: chưa kích hoạt

-- Brand Anker, 2 shop Shopee + 1 shop TikTok; giao brand
INSERT INTO core.brand (code, name) VALUES ('ANKER', 'Anker');
INSERT INTO core.shop (brand_id, platform, platform_shop_id, name) VALUES
    ((SELECT id FROM core.brand WHERE code='ANKER'), 'shopee', 'sp-1', 'Anker 1'),
    ((SELECT id FROM core.brand WHERE code='ANKER'), 'shopee', 'sp-2', 'Anker 2'),
    ((SELECT id FROM core.brand WHERE code='ANKER'), 'tiktok_shop', 'tt-1', 'Anker TikTok');
INSERT INTO core.brand_assignment (brand_id, employee_id, assignment_role, assigned_by) VALUES
    ((SELECT id FROM core.brand WHERE code='ANKER'), (SELECT id FROM emp WHERE email='nva@eroc.test'), 'operations_owner', (SELECT id FROM emp WHERE email='tpvh@eroc.test')),
    ((SELECT id FROM core.brand WHERE code='ANKER'), (SELECT id FROM emp WHERE email='ads@eroc.test'), 'ads_runner', (SELECT id FROM emp WHERE email='tpmkt@eroc.test'));

-- Kiểm tra quyền: NV Vận hành A xem mật khẩu shop Anker (scope brand), NV Thiết kế chưa kích hoạt → không có quyền nào
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM access.v_effective_permission p JOIN core.employee e ON e.id = p.employee_id
                   WHERE e.email='nva@eroc.test' AND p.permission_code='VAULT.VIEW_CREDENTIAL' AND p.scope='brand') THEN
        RAISE EXCEPTION 'NV Vận hành A phải xem được mật khẩu shop brand mình';
    END IF;
    IF EXISTS (SELECT 1 FROM access.v_effective_permission p JOIN core.employee e ON e.id = p.employee_id
               WHERE e.email='design@eroc.test') THEN
        RAISE EXCEPTION 'Tài khoản chưa kích hoạt không được có quyền (QT-01)';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM access.v_effective_permission p JOIN core.employee e ON e.id = p.employee_id
                   WHERE e.email='ceo@eroc.test' AND p.permission_code='SALES_DATA.EDIT') THEN
        RAISE EXCEPTION 'CEO phải sửa được dữ liệu đồng bộ (QT-07)';
    END IF;
END $$;

-- Dữ liệu thô 01/12 + bộ ngưỡng + chỉ số + cảnh báo Anker R3 (ví dụ trong reporting QT-05)
INSERT INTO raw.sync_run (source_system, dataset, shop_id, target_date, trigger, status, finished_at)
VALUES ('shopee', 'shop_daily', (SELECT id FROM core.shop WHERE platform_shop_id='sp-1'), '2026-12-01', 'schedule', 'succeeded', now());
INSERT INTO raw.shop_daily (shop_id, metric_date, gmv, orders, visitors, add_to_cart_visitors, source, sync_run_id)
VALUES ((SELECT id FROM core.shop WHERE platform_shop_id='sp-1'), '2026-12-01', 268000000, 900, 40000, 7752, 'api',
        (SELECT max(id) FROM raw.sync_run));
INSERT INTO ads.ad_account (platform, external_id, name, brand_id, shop_id)
VALUES ('shopee_ads', 'sp-ads-1', 'Anker 1 Ads', (SELECT id FROM core.brand WHERE code='ANKER'), (SELECT id FROM core.shop WHERE platform_shop_id='sp-1'));
INSERT INTO raw.ads_daily (ad_account_id, campaign_id, metric_date, cost, ads_gmv, source)
VALUES ((SELECT id FROM ads.ad_account WHERE external_id='sp-ads-1'), 'c1', '2026-12-01', 7400000, 199200000, 'api');

INSERT INTO sales.threshold_set (version_label, effective_from, params, created_by)
VALUES ('v2026-10-05', '2026-10-05',
        '{"R1":{"yellow":-0.20,"red":-0.35},"R2":{"yellow":-0.20,"red":-0.35},"R3":{"yellow":-0.10},
          "R4":{"yellow":{"cost":0.20,"roas":-0.15},"red":{"cost":0.40,"roas":-0.25}},
          "R5":{"floor_ratio":0.70,"yellow_band":1.2,"lookback_days":90,"window_days":3},
          "R6":{"yellow":0.85},"R7":{"visitors":0.10,"yellow":-0.15,"red":-0.30},
          "R8":{"yellow":-0.30,"min_prev_mtd":20000000},"R9":{"yellow":-0.20,"red":-0.35},
          "R10":{"min_baseline_cost":500000},"materiality_daily_gmv":10000000,"baseline_weeks":4}',
        (SELECT id FROM emp WHERE email='tpvh@eroc.test'));

INSERT INTO sales.shop_daily_metric (shop_id, metric_date, gmv, orders, visitors, ads_cost, ads_gmv, roas)
VALUES ((SELECT id FROM core.shop WHERE platform_shop_id='sp-1'), '2026-12-01', 268000000, 900, 40000, 7400000, 199200000, 26.92);

INSERT INTO sales.alert (alert_code, report_date, shop_id, rule_code, kind, level, metric_value, baseline_value, delta_pct,
                         message, handler_kind, handler_employee_id, due_at, estimated_impact_per_day, threshold_set_id)
VALUES ('20261201-ANKER1-R3', '2026-12-01', (SELECT id FROM core.shop WHERE platform_shop_id='sp-1'), 'R3', 'structural', 'yellow',
        268000000, 328000000, -0.184, 'Doanh số MTD 268M so với 328M (-18,4%)', 'shop_owner',
        (SELECT id FROM emp WHERE email='nva@eroc.test'), '2026-12-07 12:00+07', 60300000,
        (SELECT max(id) FROM sales.threshold_set));

INSERT INTO sales.monthly_target (month, brand_id, shop_id, gmv_target, nmv_target, entered_by) VALUES
    ('2026-12-01', (SELECT id FROM core.brand WHERE code='ANKER'), NULL, 8000000000, 6500000000, (SELECT id FROM emp WHERE email='tpvh@eroc.test')),
    ('2026-12-01', (SELECT id FROM core.brand WHERE code='ANKER'), (SELECT id FROM core.shop WHERE platform_shop_id='sp-1'), 6000000000, 4900000000, (SELECT id FROM emp WHERE email='tpvh@eroc.test'));

-- Vượt ngân sách ads: 100tr → 130tr, luồng tiền: TP Marketing (người gửi chọn) → KTT → CFO → CEO
INSERT INTO ads.budget (month, brand_id, platform, approved_amount)
VALUES ('2026-12-01', (SELECT id FROM core.brand WHERE code='ANKER'), 'shopee_ads', 100000000);
INSERT INTO approval.request (request_type_code, subject_type, title, requester_id, requester_department_id, amount, status, submitted_at, due_at)
VALUES ('AD_BUDGET_INCREASE', 'ads.budget_change', 'Anker Shopee tháng 12: 100tr → 130tr',
        (SELECT id FROM emp WHERE email='ads@eroc.test'), (SELECT id FROM core.department WHERE code='MARKETING'),
        30000000, 'pending', '2026-12-15 09:00+07', '2026-12-30 09:00+07');
INSERT INTO ads.budget_change (budget_id, from_amount, to_amount, reason, requested_by, approval_request_id)
VALUES ((SELECT max(id) FROM ads.budget), 100000000, 130000000, 'Sale 12.12 kéo dài',
        (SELECT id FROM emp WHERE email='ads@eroc.test'), (SELECT max(id) FROM approval.request));
UPDATE approval.request SET subject_id = (SELECT max(id) FROM ads.budget_change) WHERE id = (SELECT max(id) FROM approval.request);

INSERT INTO approval.step (request_id, step_no, approver_id, is_fixed, status, acted_at)
SELECT (SELECT max(id) FROM approval.request), s.no, (SELECT id FROM emp WHERE email = s.email), s.fixed, s.status,
       CASE WHEN s.status = 'approved' THEN now() END
FROM (VALUES (1, 'tpmkt@eroc.test', false, 'approved'), (2, 'ktt@eroc.test', true, 'approved'),
             (3, 'cfo@eroc.test', true, 'returned'),  (4, 'ceo@eroc.test', true, 'waiting')) s(no, email, fixed, status);
-- CFO trả về KTT: tạo lượt 2 cho bước 2 (không ghi đè lượt 1)
INSERT INTO approval.step (request_id, step_no, round, approver_id, is_fixed, status)
VALUES ((SELECT max(id) FROM approval.request), 2, 2, (SELECT id FROM emp WHERE email='ktt@eroc.test'), true, 'pending');
UPDATE approval.request SET current_step_id = (SELECT max(id) FROM approval.step) WHERE id = (SELECT max(id) FROM approval.request);
INSERT INTO approval.action (request_id, step_id, actor_id, action, comment)
VALUES ((SELECT max(id) FROM approval.request), (SELECT id FROM approval.step WHERE step_no=3 AND round=1 ORDER BY id DESC LIMIT 1),
        (SELECT id FROM emp WHERE email='cfo@eroc.test'), 'return', 'Bổ sung ROAS dự kiến');

-- Việc đang chờ: KTT phải thấy đơn này
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM access.v_pending_items p JOIN core.employee e ON e.id = p.employee_id
                   WHERE e.email='ktt@eroc.test' AND p.item_type='approval') THEN
        RAISE EXCEPTION 'Kế toán trưởng phải thấy đơn trả về trong Việc đang chờ bạn';
    END IF;
END $$;

-- Việc, brief, link ấn phẩm, đơn nghỉ
INSERT INTO work.task (title, assigner_id, assignee_id, created_by, brand_id, due_on)
VALUES ('Làm banner Anker Sale 12.12', (SELECT id FROM emp WHERE email='tpvh@eroc.test'), (SELECT id FROM emp WHERE email='design@eroc.test'),
        (SELECT id FROM emp WHERE email='design@eroc.test'), (SELECT id FROM core.brand WHERE code='ANKER'), '2026-12-08');
INSERT INTO content.brief (requester_id, requester_department_id, target_department_id, brand_id, body, needed_by, status)
VALUES ((SELECT id FROM emp WHERE email='nva@eroc.test'), (SELECT id FROM core.department WHERE code='OPERATIONS'),
        (SELECT id FROM core.department WHERE code='VIDEO'), (SELECT id FROM core.brand WHERE code='ANKER'),
        'Anker – video 30s – khoe sạc nhanh 65W – chạy ads TikTok Sale 12.12 – cần trước 08/12', '2026-12-08', 'idea_review');
INSERT INTO content.brief_idea (brief_id, version, idea, submitted_by)
VALUES ((SELECT max(id) FROM content.brief), 1, 'Unbox sạc 65W', (SELECT id FROM emp WHERE email='tpmkt@eroc.test'));
INSERT INTO content.asset_link (url, asset_type_code, brand_id, added_by, campaign)
VALUES ('https://drive.google.com/x', 'video', (SELECT id FROM core.brand WHERE code='ANKER'), (SELECT id FROM emp WHERE email='tpmkt@eroc.test'), 'Sale 12.12');
INSERT INTO hr.hr_request (employee_id, request_type, starts_at, ends_at, reason, status)
VALUES ((SELECT id FROM emp WHERE email='nva@eroc.test'), 'leave', '2026-12-10 08:30+07', '2026-12-11 17:30+07', 'Đi khám', 'pending');

-- Tổng kết
SELECT 'effective permissions (NV Vận hành A)' AS check_name, count(*) AS n
FROM access.v_effective_permission p JOIN core.employee e ON e.id = p.employee_id WHERE e.email = 'nva@eroc.test'
UNION ALL SELECT 'pending items', count(*) FROM access.v_pending_items
UNION ALL SELECT 'approval steps', count(*) FROM approval.step
UNION ALL SELECT 'sale days seeded', count(*) FROM sales.sale_calendar;

ROLLBACK;
