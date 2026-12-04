-- =============================================================================
-- 04_content.sql — Marketing & nội dung (brief / order media) + Tài liệu & biểu mẫu
-- Vùng: marketing-content QT-01..QT-04, documents QT-01..QT-03, ai-assistant QT-02/QT-04
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS content;

-- Brief (= order media). Gửi cho team Video hoặc team Thiết kế, cùng quy trình.
-- Trạng thái: Mới gửi → Đang lên ý tưởng → Chờ đồng ý ý tưởng → Đang làm → Chờ duyệt → Hoàn thành
--             (+ Huỷ, Đang trễ hạn). Bước "Chờ duyệt" dùng approval.request loại MEDIA.
CREATE TABLE content.brief (
    id                      bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    requester_id            bigint NOT NULL REFERENCES core.employee(id),
    requester_department_id bigint NOT NULL REFERENCES core.department(id),
    target_department_id    bigint NOT NULL REFERENCES core.department(id),  -- VIDEO hoặc DESIGN
    brand_id                bigint REFERENCES core.brand(id),
    project_id              bigint REFERENCES work.project(id),
    body                    text NOT NULL,     -- 1 đoạn chữ: brand, loại ấn phẩm, ý tưởng, mục đích, hạn
    asset_type_code         text,              -- loại ấn phẩm nếu chọn được (video, banner...)
    needed_by               date NOT NULL,
    is_important            boolean NOT NULL DEFAULT false,  -- quan trọng: thêm TP Content / CEO duyệt
    status                  text NOT NULL DEFAULT 'submitted'
                            CHECK (status IN ('submitted', 'ideating', 'idea_review', 'in_production',
                                              'final_review', 'completed', 'cancelled', 'overdue')),
    handler_id              bigint REFERENCES core.employee(id),   -- người team Video/Thiết kế nhận làm
    approval_request_id     bigint REFERENCES approval.request(id),
    final_asset_url         text,              -- link Google Drive khi Hoàn thành
    completed_at            timestamptz,
    cancelled_by            bigint REFERENCES core.employee(id),
    created_at              timestamptz NOT NULL DEFAULT now(),
    updated_at              timestamptz NOT NULL DEFAULT now()
);

-- Các vòng ý tưởng: gửi ý tưởng, người gửi brief đồng ý / không đồng ý kèm góp ý (không giới hạn lần).
CREATE TABLE content.brief_idea (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brief_id      bigint NOT NULL REFERENCES content.brief(id),
    version       int NOT NULL,
    idea          text NOT NULL,
    submitted_by  bigint NOT NULL REFERENCES core.employee(id),
    submitted_at  timestamptz NOT NULL DEFAULT now(),
    decision      text CHECK (decision IN ('accepted', 'rejected')),
    feedback      text,
    decided_at    timestamptz,
    UNIQUE (brief_id, version)
);

-- Lịch quay (chi tiết làm sau).
CREATE TABLE content.shooting_slot (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brief_id    bigint REFERENCES content.brief(id),
    starts_at   timestamptz NOT NULL,
    ends_at     timestamptz NOT NULL,
    location    text,
    note        text,
    created_by  bigint NOT NULL REFERENCES core.employee(id)
);

-- Loại ấn phẩm (cấu hình): Video, Ảnh sản phẩm, Banner, Bài viết, Livestream.
CREATE TABLE content.asset_type (
    code  text PRIMARY KEY,
    name  text NOT NULL
);

-- Link ấn phẩm (F-31). File gốc trên Google Drive; hệ thống chỉ lưu link.
-- Xoá = soft delete để giữ lịch sử (QT-03); thay đổi ghi vào core.audit_log.
CREATE TABLE content.asset_link (
    id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    url              text NOT NULL,
    asset_type_code  text NOT NULL REFERENCES content.asset_type(code),
    brand_id         bigint NOT NULL REFERENCES core.brand(id),
    title            text,
    campaign         text,
    made_on          date,
    made_by_id       bigint REFERENCES core.employee(id),
    added_by         bigint NOT NULL REFERENCES core.employee(id),
    brief_id         bigint REFERENCES content.brief(id),   -- link tự sinh khi brief Hoàn thành
    added_at         timestamptz NOT NULL DEFAULT now(),
    deleted_at       timestamptz,
    deleted_by       bigint REFERENCES core.employee(id)
);
CREATE INDEX asset_link_search_idx ON content.asset_link (brand_id, asset_type_code) WHERE deleted_at IS NULL;

-- Biểu mẫu văn bản (F-32, làm sau): mẫu có biến, người dùng điền để tạo văn bản.
CREATE TABLE content.document_template (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        text NOT NULL,
    body        text NOT NULL,                 -- nội dung có placeholder {{brand}}, {{ngay}}...
    fields      jsonb NOT NULL DEFAULT '[]',   -- định nghĩa các ô cần điền
    owner_id    bigint NOT NULL REFERENCES core.employee(id),
    is_active   boolean NOT NULL DEFAULT true,
    created_at  timestamptz NOT NULL DEFAULT now()
);

-- Tài liệu nội bộ cho chatbot (SOP, bảng giá, phí sàn, chính sách brand — Trợ lý AI QT-02, QT-04).
CREATE TABLE content.knowledge_document (
    id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title            text NOT NULL,
    category         text NOT NULL CHECK (category IN ('sop', 'price_list', 'platform_fee', 'brand_policy', 'other')),
    brand_id         bigint REFERENCES core.brand(id),
    department_id    bigint REFERENCES core.department(id),  -- phòng sở hữu (cho mức 'department')
    body             text,                     -- nội dung (hoặc trích từ file)
    source_url       text,
    confidentiality  access.confidentiality NOT NULL DEFAULT 'department',
    uploaded_by      bigint NOT NULL REFERENCES core.employee(id),
    updated_at       timestamptz NOT NULL DEFAULT now()
);
