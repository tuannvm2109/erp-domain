-- =============================================================================
-- 03_work.sql — Công việc & dự án (vùng tasks QT-01..QT-04)
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS work;

CREATE TABLE work.project (
    id           bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name         text NOT NULL,                   -- "Sale 12.12 Anker"
    description  text,
    brand_id     bigint REFERENCES core.brand(id),
    owner_id     bigint NOT NULL REFERENCES core.employee(id),
    starts_on    date,
    ends_on      date,
    status       text NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'done', 'cancelled')),
    created_at   timestamptz NOT NULL DEFAULT now()
);

-- Việc. Trạng thái: Cần làm, Đang làm, Xong, Tạm dừng, Huỷ, Đang trễ hạn.
-- 'overdue' do job hệ thống đặt khi quá hạn mà chưa Xong (không áp dụng khi Tạm dừng).
CREATE TABLE work.task (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_id    bigint REFERENCES work.project(id),
    title         text NOT NULL,
    description   text,
    assigner_id   bigint NOT NULL REFERENCES core.employee(id),  -- người giao (người nhận tự tạo thì ghi cấp trên đã giao miệng)
    assignee_id   bigint NOT NULL REFERENCES core.employee(id),
    created_by    bigint NOT NULL REFERENCES core.employee(id),
    brand_id      bigint REFERENCES core.brand(id),
    priority      text CHECK (priority IN ('low', 'normal', 'high')),
    due_on        date NOT NULL,
    status        text NOT NULL DEFAULT 'todo'
                  CHECK (status IN ('todo', 'in_progress', 'done', 'paused', 'cancelled', 'overdue')),
    started_at    timestamptz,
    completed_at  timestamptz,
    closed_by     bigint REFERENCES core.employee(id),   -- cấp trên duyệt đóng/huỷ việc trễ hạn (QT-03)
    due_reminded_at timestamptz,                          -- đã báo trước hạn 1 ngày
    created_at    timestamptz NOT NULL DEFAULT now(),
    updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX task_assignee_idx ON work.task (assignee_id, status);
CREATE INDEX task_open_due_idx ON work.task (due_on) WHERE status IN ('todo', 'in_progress');

CREATE TABLE work.task_attachment (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    task_id     bigint NOT NULL REFERENCES work.task(id),
    url         text NOT NULL,                    -- link Google Drive
    label       text,
    added_by    bigint NOT NULL REFERENCES core.employee(id),
    added_at    timestamptz NOT NULL DEFAULT now()
);

-- Lịch sử đổi trạng thái / dời hạn (người giao được dời hạn chót).
CREATE TABLE work.task_event (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    task_id     bigint NOT NULL REFERENCES work.task(id),
    actor_id    bigint REFERENCES core.employee(id),
    event_type  text NOT NULL CHECK (event_type IN ('status_change', 'due_change', 'reassign', 'comment')),
    from_value  text,
    to_value    text,
    comment     text,
    created_at  timestamptz NOT NULL DEFAULT now()
);
