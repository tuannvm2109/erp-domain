-- =============================================================================
-- 08_people.sql — KPI (kpi QT-01..QT-04) + Nhân sự (hr QT-01..QT-03)
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS kpi;
CREATE SCHEMA IF NOT EXISTS hr;

-- Tiêu chí KPI đặt sẵn + cách lấy số thực tế (QT-03).
CREATE TABLE kpi.criterion (
    code         text PRIMARY KEY,          -- SALES_GMV, SALES_NMV, ADS_ROAS, ADS_COST, TASKS_ON_TIME, BRIEFS_DONE, CUSTOM
    name         text NOT NULL,
    actual_source text NOT NULL CHECK (actual_source IN ('auto_sales', 'auto_ads', 'auto_tasks', 'auto_briefs', 'manual')),
    unit         text NOT NULL,             -- 'vnd', 'ratio', 'count'
    is_active    boolean NOT NULL DEFAULT true
);

-- KPI tháng của một nhân viên (không gắn lương thưởng — QT-02).
CREATE TABLE kpi.employee_kpi (
    id           bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    month        date NOT NULL CHECK (extract(day FROM month) = 1),
    employee_id  bigint NOT NULL REFERENCES core.employee(id),
    set_by       bigint NOT NULL REFERENCES core.employee(id),
    created_at   timestamptz NOT NULL DEFAULT now(),
    updated_at   timestamptz NOT NULL DEFAULT now(),
    UNIQUE (month, employee_id)
);

CREATE TABLE kpi.employee_kpi_item (
    id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_kpi_id  bigint NOT NULL REFERENCES kpi.employee_kpi(id),
    criterion_code   text NOT NULL REFERENCES kpi.criterion(code),
    custom_name      text,                  -- với CUSTOM: "số buổi livestream hỗ trợ"
    brand_id         bigint REFERENCES core.brand(id),  -- với tiêu chí doanh số/ads: brand nào
    target_value     numeric(18,4),         -- để trống/0 = không dùng, không tính %
    actual_value     numeric(18,4),         -- tự động hoặc trưởng nhóm nhập
    actual_updated_at timestamptz,
    actual_entered_by bigint REFERENCES core.employee(id)
);

-- Lịch làm việc chuẩn do Nhân sự cài (QT-01). Có hiệu lực theo ngày để đổi được.
CREATE TABLE hr.work_schedule (
    id                 bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    effective_from     date NOT NULL UNIQUE,
    start_time         time NOT NULL,       -- 08:30
    end_time           time NOT NULL,       -- 17:30
    late_grace_minutes int NOT NULL DEFAULT 5,
    workdays           int[] NOT NULL DEFAULT ARRAY[1,2,3,4,5],  -- ISO: 1=Thứ Hai
    office_networks    cidr[] NOT NULL DEFAULT '{}',              -- chỉ chấm công khi dùng wifi công ty
    created_by         bigint NOT NULL REFERENCES core.employee(id)
);

-- Chấm công vào/ra.
CREATE TABLE hr.attendance (
    employee_id     bigint NOT NULL REFERENCES core.employee(id),
    work_date       date NOT NULL,
    check_in_at     timestamptz,
    check_in_ip     inet,
    check_out_at    timestamptz,
    check_out_ip    inet,
    late_minutes    int,
    early_minutes   int,
    adjusted_by_request_id bigint,          -- đơn quên chấm công đã duyệt
    PRIMARY KEY (employee_id, work_date)
);

-- Đơn từ: nghỉ phép, đi muộn/về sớm, làm thêm, công tác, quên chấm công.
-- Duyệt qua approval (quản lý trực tiếp → Nhân sự). Duyệt xong bảng công tự sửa (QT-02).
CREATE TABLE hr.hr_request (
    id                   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id          bigint NOT NULL REFERENCES core.employee(id),
    request_type         text NOT NULL CHECK (request_type IN ('leave', 'late_early', 'overtime', 'business_trip', 'missed_checkin')),
    leave_kind           text,              -- phép năm / không lương... (chưa rõ, để text)
    starts_at            timestamptz NOT NULL,
    ends_at              timestamptz NOT NULL,
    reason               text,
    approval_request_id  bigint REFERENCES approval.request(id),
    status               text NOT NULL DEFAULT 'draft'
                         CHECK (status IN ('draft', 'pending', 'approved', 'rejected', 'withdrawn', 'expired')),
    created_at           timestamptz NOT NULL DEFAULT now(),
    CHECK (ends_at >= starts_at)
);
ALTER TABLE hr.attendance ADD CONSTRAINT attendance_request_fk
    FOREIGN KEY (adjusted_by_request_id) REFERENCES hr.hr_request(id);

-- Bảng công tháng: Nhân sự chốt cuối tháng, xuất ra tính lương ngoài hệ thống.
CREATE TABLE hr.timesheet (
    month         date NOT NULL CHECK (extract(day FROM month) = 1),
    employee_id   bigint NOT NULL REFERENCES core.employee(id),
    work_days     numeric(5,2),
    late_count    int,
    late_minutes  int,
    leave_days    numeric(5,2),
    overtime_hours numeric(6,2),
    details       jsonb,                    -- từng ngày
    status        text NOT NULL DEFAULT 'open' CHECK (status IN ('open', 'locked')),
    locked_by     bigint REFERENCES core.employee(id),
    locked_at     timestamptz,
    PRIMARY KEY (month, employee_id)
);

-- Phiếu lương: lương tính ngoài hệ thống, nhập file vào để nhân viên xem của mình (Tổ chức QT-05).
-- Mức 'secret': chỉ chính người đó, Kế toán, Nhân sự, BGĐ xem. (Cần xác nhận có đưa lương vào hệ thống không.)
CREATE TABLE hr.payslip (
    month         date NOT NULL CHECK (extract(day FROM month) = 1),
    employee_id   bigint NOT NULL REFERENCES core.employee(id),
    net_amount    numeric(18,2),
    details       jsonb,
    file_url      text,
    imported_by   bigint NOT NULL REFERENCES core.employee(id),
    imported_at   timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (month, employee_id)
);

-- Hồ sơ ứng viên (QT-03).
CREATE TABLE hr.candidate (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name      text NOT NULL,
    position       text NOT NULL,
    department_id  bigint REFERENCES core.department(id),  -- phòng cần tuyển (trưởng phòng đó xem được)
    phone          text,
    email          text,
    cv_url         text,
    interview_on   date,
    result         text NOT NULL DEFAULT 'reviewing' CHECK (result IN ('reviewing', 'passed', 'failed')),
    note           text,
    created_by     bigint NOT NULL REFERENCES core.employee(id),
    created_at     timestamptz NOT NULL DEFAULT now()
);
