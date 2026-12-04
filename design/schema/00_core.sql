-- =============================================================================
-- 00_core.sql — Tổ chức, brand/shop, sản phẩm, audit
-- Vùng: organization (Tổ chức & phân quyền), marketplace-data (Brand, Shop)
-- Bản nháp thiết kế v0.1 (2026-12-04). Đúng hướng nghiệp vụ, field sẽ còn sửa.
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS core;

-- Phòng ban. Mỗi phòng 1 trưởng bộ phận; một người có thể làm trưởng nhiều phòng
-- (VD trưởng phòng Marketing kiêm Video) → head_employee_id trỏ cùng một người.
CREATE TABLE core.department (
    id                bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code              text NOT NULL UNIQUE,              -- MARKETING, OPERATIONS, VIDEO, KOL_BOOKING, ...
    name              text NOT NULL,
    head_employee_id  bigint,                            -- FK thêm sau khi có bảng employee
    is_active         boolean NOT NULL DEFAULT true,
    created_at        timestamptz NOT NULL DEFAULT now()
);

-- Nhóm trong phòng. Hiện chỉ phòng Vận hành có cấp Quản lý nhóm.
CREATE TABLE core.team (
    id                   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_id        bigint NOT NULL REFERENCES core.department(id),
    name                 text NOT NULL,
    manager_employee_id  bigint,
    is_active            boolean NOT NULL DEFAULT true
);

-- Nhân viên = tài khoản đăng nhập (QT-01..QT-03, QT-09 vùng Tổ chức).
-- Không xoá, chỉ khoá (QT-02). Nhân viên quay lại thì mở lại chính bản ghi này (QT-09).
CREATE TABLE core.employee (
    id                  bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_code       text UNIQUE,
    full_name           text NOT NULL,
    email               text NOT NULL UNIQUE,
    phone               text NOT NULL,
    department_id       bigint NOT NULL REFERENCES core.department(id),
    team_id             bigint REFERENCES core.team(id),
    job_title           text NOT NULL,                   -- chức vụ hiển thị
    direct_manager_id   bigint REFERENCES core.employee(id),
    joined_on           date NOT NULL,
    status              text NOT NULL DEFAULT 'active'
                        CHECK (status IN ('active', 'locked')),
    locked_at           timestamptz,
    preferred_language  text NOT NULL DEFAULT 'vi' CHECK (preferred_language IN ('vi', 'en', 'zh')),
    password_hash       text,                            -- hoặc dùng SSO; để null nếu đăng nhập ngoài
    last_login_at       timestamptz,
    created_at          timestamptz NOT NULL DEFAULT now(),
    updated_at          timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE core.department
    ADD CONSTRAINT department_head_fk FOREIGN KEY (head_employee_id) REFERENCES core.employee(id);
ALTER TABLE core.team
    ADD CONSTRAINT team_manager_fk FOREIGN KEY (manager_employee_id) REFERENCES core.employee(id);

-- Vai trò đặc biệt ngoài "trưởng bộ phận / quản lý nhóm / nhân viên" (suy ra từ department, team).
-- Một người có thể giữ nhiều vai trò.
CREATE TABLE core.employee_role (
    employee_id  bigint NOT NULL REFERENCES core.employee(id),
    role_code    text NOT NULL CHECK (role_code IN (
                    'CEO', 'CFO', 'BOARD',            -- Ban Giám đốc (CEO, CFO cũng là BOARD)
                    'DIRECTOR_B2B', 'DIRECTOR_OPS',
                    'CHIEF_ACCOUNTANT', 'ACCOUNTANT',
                    'HR',                             -- thành viên phòng Nhân sự có quyền HR
                    'SYSTEM_ADMIN'                    -- "Dev / người phụ trách triển khai"
                 )),
    granted_at   timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, role_code)
);

-- Lịch sử vào làm / chuyển phòng / nghỉ / quay lại.
CREATE TABLE core.employment_event (
    id                  bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id         bigint NOT NULL REFERENCES core.employee(id),
    event_type          text NOT NULL CHECK (event_type IN ('join', 'transfer', 'leave', 'rejoin')),
    effective_on        date NOT NULL,
    from_department_id  bigint REFERENCES core.department(id),
    to_department_id    bigint REFERENCES core.department(id),
    note                text,
    recorded_by         bigint NOT NULL REFERENCES core.employee(id),
    recorded_at         timestamptz NOT NULL DEFAULT now()
);

-- Brand. operating_model: gian hàng của công ty hay vận hành cùng đối tác (overview).
CREATE TABLE core.brand (
    id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code             text NOT NULL UNIQUE,               -- ANKER, HAVIT, ...
    name             text NOT NULL,
    operating_model  text NOT NULL DEFAULT 'own' CHECK (operating_model IN ('own', 'partner')),
    is_active        boolean NOT NULL DEFAULT true,
    created_at       timestamptz NOT NULL DEFAULT now()
);

-- Nền tảng bán (SalesChannel). Dùng text + CHECK để dễ thêm.
-- shop: gian hàng của 1 brand trên 1 sàn; 1 brand có thể nhiều shop cùng sàn (Anker 1, Anker 2).
CREATE TABLE core.shop (
    id                bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand_id          bigint NOT NULL REFERENCES core.brand(id),
    platform          text NOT NULL CHECK (platform IN ('shopee', 'tiktok_shop', 'lazada', 'facebook', 'website', 'b2b')),
    platform_shop_id  text,                              -- id shop phía sàn
    name              text NOT NULL,
    is_active         boolean NOT NULL DEFAULT true,
    created_at        timestamptz NOT NULL DEFAULT now(),
    UNIQUE (platform, platform_shop_id)
);

-- Ai phụ trách brand với vai trò gì. Dùng cho: người phụ trách shop (cảnh báo),
-- người chạy ads của brand (vùng Quảng cáo QT-03, QT-06), quyền xem việc theo brand (Công việc QT-04),
-- quyền xem mật khẩu shop (Hạ tầng QT-05).
CREATE TABLE core.brand_assignment (
    id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand_id         bigint NOT NULL REFERENCES core.brand(id),
    shop_id          bigint REFERENCES core.shop(id),    -- null = cả brand
    employee_id      bigint NOT NULL REFERENCES core.employee(id),
    assignment_role  text NOT NULL CHECK (assignment_role IN ('operations_owner', 'ads_runner', 'other')),
    ads_platform     text,                               -- với ads_runner: shopee / tiktok_shop / meta / google
    valid_from       date NOT NULL DEFAULT current_date,
    valid_to         date,                               -- null = đang phụ trách
    assigned_by      bigint NOT NULL REFERENCES core.employee(id),
    created_at       timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX brand_assignment_active_idx ON core.brand_assignment (brand_id, assignment_role) WHERE valid_to IS NULL;

-- Kênh con trong 1 shop (giỏ hàng, Live, Video, Affiliate) → phòng chịu trách nhiệm (Báo cáo QT-15).
CREATE TABLE core.subchannel_owner (
    subchannel     text PRIMARY KEY CHECK (subchannel IN ('product_card', 'live', 'video', 'affiliate', 'other')),
    department_id  bigint REFERENCES core.department(id) -- null = nhân viên Vận hành của shop
);

-- Danh mục sản phẩm/SKU chung (khớp giữa sàn và kho Seven Seas).
CREATE TABLE core.product (
    id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand_id   bigint NOT NULL REFERENCES core.brand(id),
    sku        text NOT NULL UNIQUE,
    name       text NOT NULL,
    is_active  boolean NOT NULL DEFAULT true
);

-- Cấu hình hệ thống: mọi con số "agent đề xuất" để ở đây, sửa không cần code.
-- VD: approval.default_due_days=15, task.reminder_days_before=1, transfer.keep_old_permissions_days=30
CREATE TABLE core.setting (
    key         text PRIMARY KEY,
    value       jsonb NOT NULL,
    description text,
    updated_by  bigint REFERENCES core.employee(id),
    updated_at  timestamptz NOT NULL DEFAULT now()
);

-- Nhật ký thay đổi dùng chung: ai sửa gì, lúc nào, lý do (Tổ chức QT-07: CEO sửa dữ liệu đồng bộ;
-- Tài liệu QT-03: sửa/xoá link; kho mật khẩu...).
CREATE TABLE core.audit_log (
    id           bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    actor_id     bigint REFERENCES core.employee(id),   -- null = hệ thống
    action       text NOT NULL,                         -- create / update / delete / view / login ...
    entity_type  text NOT NULL,                         -- 'raw.shop_daily', 'docs.asset_link', ...
    entity_id    text NOT NULL,
    before_data  jsonb,
    after_data   jsonb,
    reason       text,
    occurred_at  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX audit_log_entity_idx ON core.audit_log (entity_type, entity_id);
