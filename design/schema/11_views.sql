-- =============================================================================
-- 11_views.sql — View dùng chung: quyền hiệu lực, việc đang chờ bạn
-- =============================================================================

-- Các "subject" mà một nhân viên thuộc về (xem 01_access.sql). Chỉ tính nhân viên đang làm
-- và đã được kích hoạt (QT-01: tài khoản mới chỉ xem bảng tin).
CREATE VIEW access.v_employee_subject AS
WITH active AS (
    SELECT e.* FROM core.employee e
    JOIN access.employee_activation a ON a.employee_id = e.id
    WHERE e.status = 'active'
)
SELECT id AS employee_id, 'EMPLOYEE'::text AS subject, NULL::bigint AS scope_ref_id FROM active
UNION ALL
SELECT a.id, 'DEPT:' || d.code, d.id FROM active a JOIN core.department d ON d.id = a.department_id
UNION ALL
SELECT a.id, 'ROLE:' || r.role_code, NULL FROM active a JOIN core.employee_role r ON r.employee_id = a.id
UNION ALL  -- CEO, CFO thuộc Ban Giám đốc
SELECT a.id, 'ROLE:BOARD', NULL FROM active a JOIN core.employee_role r ON r.employee_id = a.id
WHERE r.role_code IN ('CEO', 'CFO')
UNION ALL
SELECT a.id, s.subj, d.id FROM active a JOIN core.department d ON d.head_employee_id = a.id
CROSS JOIN LATERAL (VALUES ('DEPT_HEAD'), ('DEPT_HEAD:' || d.code)) s(subj)
UNION ALL
SELECT a.id, 'TEAM_MANAGER', t.department_id FROM active a JOIN core.team t ON t.manager_employee_id = a.id
UNION ALL
SELECT a.id,
       CASE ba.assignment_role WHEN 'operations_owner' THEN 'BRAND_OWNER' ELSE 'BRAND_ADS_RUNNER' END,
       ba.brand_id
FROM active a JOIN core.brand_assignment ba ON ba.employee_id = a.id
WHERE ba.valid_to IS NULL AND ba.assignment_role IN ('operations_owner', 'ads_runner');

-- Quyền hiệu lực = quyền mặc định theo subject  ∪  quyền được cấp còn hạn.
-- scope_ref_id: department_id (scope department), brand_id (scope brand), null (own/all).
CREATE VIEW access.v_effective_permission AS
SELECT DISTINCT s.employee_id, d.permission_code, d.scope,
       CASE WHEN d.scope IN ('department', 'brand') THEN s.scope_ref_id END AS scope_ref_id,
       'default:' || s.subject AS via
FROM access.v_employee_subject s
JOIN access.role_default_permission d ON d.subject = s.subject
UNION
SELECT g.employee_id, g.permission_code, g.scope, g.scope_ref_id, 'grant:' || g.source
FROM access.permission_grant g
JOIN core.employee e ON e.id = g.employee_id AND e.status = 'active'
WHERE g.revoked_at IS NULL AND (g.expires_at IS NULL OR g.expires_at > now());

-- "Việc đang chờ bạn": chỉ gom để hiển thị, mỗi loại giữ cách xử lý riêng (OQ-001).
CREATE VIEW access.v_pending_items AS
SELECT t.assignee_id AS employee_id, 'task'::text AS item_type, t.id AS item_id, t.title, t.due_on::timestamptz AS due_at
FROM work.task t WHERE t.status IN ('todo', 'in_progress', 'overdue')
UNION ALL
SELECT s.approver_id, 'approval', r.id, r.title, r.due_at
FROM approval.step s JOIN approval.request r ON r.current_step_id = s.id
WHERE r.status = 'pending' AND s.status = 'pending'
UNION ALL
SELECT b.handler_id, 'brief', b.id, left(b.body, 80), b.needed_by::timestamptz
FROM content.brief b WHERE b.handler_id IS NOT NULL AND b.status IN ('ideating', 'in_production')
UNION ALL
SELECT b.requester_id, 'brief_idea_review', b.id, left(b.body, 80), b.needed_by::timestamptz
FROM content.brief b WHERE b.status = 'idea_review';
