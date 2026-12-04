-- =============================================================================
-- 09_finance.sql — Thu chi (finance QT-01..QT-05). GÁC LẠI ở bản đầu (đang làm trên MISA),
-- nhưng giữ bảng để luồng duyệt tiền (ads vượt ngân sách, phiếu quà tặng) có chỗ dùng chung về sau.
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS finance;

-- Đề nghị thanh toán & tạm ứng.
-- Trạng thái sau duyệt: approved → paid (kế toán chuyển tiền) → settled (chỉ tạm ứng: đã hoàn ứng).
CREATE TABLE finance.money_request (
    id                   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    kind                 text NOT NULL CHECK (kind IN ('payment', 'advance')),
    requester_id         bigint NOT NULL REFERENCES core.employee(id),
    department_id        bigint NOT NULL REFERENCES core.department(id),
    purpose              text NOT NULL,
    payee                text,
    amount               numeric(18,2) NOT NULL CHECK (amount > 0),
    brand_id             bigint REFERENCES core.brand(id),
    approval_request_id  bigint REFERENCES approval.request(id),
    status               text NOT NULL DEFAULT 'draft'
                         CHECK (status IN ('draft', 'pending', 'returned', 'rejected', 'withdrawn', 'expired',
                                           'approved', 'paid', 'settled')),
    paid_at              timestamptz,
    paid_by              bigint REFERENCES core.employee(id),
    parent_advance_id    bigint REFERENCES finance.money_request(id),  -- đề nghị thanh toán phần thiếu của tạm ứng
    created_at           timestamptz NOT NULL DEFAULT now()
);

-- Hoá đơn, chứng từ đính kèm (người làm việc tự lo — QT-04).
CREATE TABLE finance.money_request_document (
    id                bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    money_request_id  bigint NOT NULL REFERENCES finance.money_request(id),
    doc_type          text NOT NULL CHECK (doc_type IN ('invoice', 'receipt', 'other')),
    amount            numeric(18,2),
    file_url          text NOT NULL,
    uploaded_by       bigint NOT NULL REFERENCES core.employee(id),
    uploaded_at       timestamptz NOT NULL DEFAULT now()
);

-- Hoàn ứng (QT-05).
CREATE TABLE finance.advance_settlement (
    money_request_id  bigint PRIMARY KEY REFERENCES finance.money_request(id),
    spent_amount      numeric(18,2) NOT NULL,
    refunded_amount   numeric(18,2) NOT NULL DEFAULT 0,
    settled_by        bigint NOT NULL REFERENCES core.employee(id),
    settled_at        timestamptz NOT NULL DEFAULT now()
);

-- Ngân sách phòng ban (hiện chưa đặt).
CREATE TABLE finance.department_budget (
    department_id  bigint NOT NULL REFERENCES core.department(id),
    period_start   date NOT NULL,
    period_end     date NOT NULL,
    amount         numeric(18,2) NOT NULL,
    PRIMARY KEY (department_id, period_start)
);
