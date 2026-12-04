-- =============================================================================
-- 01_access.sql — Phân quyền theo vùng quyền (Tổ chức QT-01, QT-03, QT-04..QT-08, QT-10)
-- Xem design/permissions.md cho danh mục quyền và cách tính quyền hiệu lực.
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS access;

-- Vùng quyền (PermissionArea): gom quyền theo nhóm dữ liệu.
CREATE TABLE access.permission_area (
    code        text PRIMARY KEY,          -- ORG, APPROVAL, TASK, SALES_DATA, REPORT, ADS, ...
    name        text NOT NULL,
    sort_order  int NOT NULL DEFAULT 0
);

-- Quyền cụ thể. allowed_scopes: phạm vi nào hợp lệ cho quyền này.
CREATE TABLE access.permission (
    code            text PRIMARY KEY,      -- 'REPORT.VIEW_SALES', 'INVENTORY.VIEW', ...
    area_code       text NOT NULL REFERENCES access.permission_area(code),
    name            text NOT NULL,
    description     text,
    allowed_scopes  text[] NOT NULL DEFAULT ARRAY['all'],
    is_sensitive    boolean NOT NULL DEFAULT false  -- quyền nhạy cảm: chỉ BGĐ/HR cấp
);

-- Quyền mặc định theo vai trò. "subject" là một vai trò suy ra:
--   EMPLOYEE                 mọi nhân viên đã được kích hoạt (QT-01)
--   ROLE:<role_code>         core.employee_role (ROLE:BOARD, ROLE:HR, ROLE:SYSTEM_ADMIN...)
--   DEPT_HEAD                trưởng bộ phận bất kỳ;  DEPT_HEAD:<dept_code> trưởng của phòng cụ thể
--   TEAM_MANAGER             quản lý nhóm
--   DEPT:<dept_code>         mọi người trong phòng (VD DEPT:WAREHOUSE)
--   BRAND_OWNER / BRAND_ADS_RUNNER   theo core.brand_assignment, phạm vi = brand được giao
CREATE TABLE access.role_default_permission (
    subject          text NOT NULL,
    permission_code  text NOT NULL REFERENCES access.permission(code),
    scope            text NOT NULL CHECK (scope IN ('own', 'department', 'brand', 'all')),
    PRIMARY KEY (subject, permission_code)
);

-- Quyền bật thêm cho từng người (quản lý bật/tắt; cấp trên chia sẻ chéo phòng — QT-10;
-- giữ quyền cũ khi chuyển phòng — QT-03).
CREATE TABLE access.permission_grant (
    id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id      bigint NOT NULL REFERENCES core.employee(id),
    permission_code  text NOT NULL REFERENCES access.permission(code),
    scope            text NOT NULL CHECK (scope IN ('own', 'department', 'brand', 'all')),
    scope_ref_id     bigint,               -- department_id hoặc brand_id khi scope là department/brand cụ thể
    source           text NOT NULL DEFAULT 'manual'
                     CHECK (source IN ('manual', 'cross_department_share', 'transfer_carryover')),
    granted_by       bigint NOT NULL REFERENCES core.employee(id),
    granted_at       timestamptz NOT NULL DEFAULT now(),
    expires_at       timestamptz,          -- transfer_carryover: +30 ngày (setting), gia hạn được
    revoked_at       timestamptz,
    revoked_by       bigint REFERENCES core.employee(id),
    note             text
);
CREATE INDEX permission_grant_active_idx ON access.permission_grant (employee_id) WHERE revoked_at IS NULL;

-- Trạng thái "đã kích hoạt": tài khoản mới chỉ xem bảng tin (QT-01) cho tới khi quản lý thêm quyền.
CREATE TABLE access.employee_activation (
    employee_id   bigint PRIMARY KEY REFERENCES core.employee(id),
    activated_by  bigint NOT NULL REFERENCES core.employee(id),
    activated_at  timestamptz NOT NULL DEFAULT now()
);

-- Mức bảo mật cho tài liệu/số liệu (Trợ lý AI QT-04): dùng chung cho mọi bảng có cột confidentiality.
-- 'public' = Chung, 'department' = Phòng ban (mặc định), 'secret' = Mật (chỉ BGĐ).
-- (Khai báo dạng domain để các module dùng lại.)
CREATE DOMAIN access.confidentiality AS text
    DEFAULT 'department'
    CHECK (VALUE IN ('public', 'department', 'secret'));
