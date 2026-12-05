# Thiết kế hệ thống (v0.1)

> Người viết: technical lead (Claude) | Ngày: 2026-12-04 | Trạng thái: **Nháp – đúng hướng ~80%**
> Dựa trên `domain/` sau buổi bàn giao (`domain/handoff.md`) và 6 câu trả lời ngày 2026-12-04.
> Field, tên bảng chắc chắn còn sửa khi code. Mỗi lần sửa nghiệp vụ trong `domain/`, cập nhật thư mục này.

## Đọc theo thứ tự

| File | Nội dung |
|---|---|
| [architecture.md](architecture.md) | Các khối của hệ thống, luồng dữ liệu, công nghệ đề xuất, thứ tự làm |
| [data-model.md](data-model.md) | Mô hình dữ liệu: 15 schema, ~94 bảng, sơ đồ quan hệ, quy ước |
| [permissions.md](permissions.md) | Vùng quyền, 18 vùng / 58 quyền, cách tính quyền hiệu lực |
| [approval-engine.md](approval-engine.md) | Bộ máy duyệt dùng chung: đối tượng, tình trạng, luồng tiền, uỷ quyền, hạn 15 ngày |
| [data-contract.md](data-contract.md) | Hợp đồng dữ liệu thô giữa công cụ lấy dữ liệu và ERP |
| [metrics.md](metrics.md) | Công thức dev đề xuất: NMV bản 1, "vì sao doanh số thay đổi", chỉ số riêng từng sàn, dự báo |
| [infrastructure.md](infrastructure.md) | Đề xuất máy chủ (OQ-007), sao lưu, ước tính chi phí AI so với trần 10 triệu |
| [schema/](schema/) | DDL PostgreSQL chạy được + dữ liệu danh mục + kịch bản chạy thử |

## Kiểm chứng

Toàn bộ `schema/*.sql` đã chạy trên PostgreSQL 16 (2026-12-04): tạo đủ bảng, nạp danh mục, và
`99_smoke_test.sql` chạy qua các kịch bản: phân quyền (tài khoản chưa kích hoạt không có quyền; NV Vận hành
xem mật khẩu shop brand mình; CEO sửa dữ liệu đồng bộ), duyệt vượt ngân sách ads có trả về KTT,
"việc đang chờ bạn", cảnh báo Anker R3, target tháng. Chạy lại:

```bash
createdb erp_check
for f in design/schema/*.sql; do psql -d erp_check -v ON_ERROR_STOP=1 -f "$f"; done
```

## Quyết định kỹ thuật chính

| # | Quyết định | Lý do | Nguồn nghiệp vụ |
|---|---|---|---|
| T-01 | Một database PostgreSQL, chia schema theo vùng nghiệp vụ | Một người vận hành, cần báo cáo chéo vùng, ~vài triệu dòng/năm là nhỏ với Postgres | overview (quy mô), F-28 |
| T-02 | Công cụ lấy dữ liệu chỉ ghi schema `raw`; ERP tự tính mọi chỉ số vào schema `sales` | Chuyên gia chốt; tính lại được khi đổi công thức | reporting QT-00 |
| T-03 | Một bộ máy duyệt dùng chung (`approval`), các vùng gắn đối tượng của mình vào | ≥ 12 loại giấy tờ dùng chung một kiểu duyệt | approval QT-01..10 |
| T-04 | Quyền = mặc định theo vai trò + quyền bật thêm theo người, có phạm vi và hạn | Chuyên gia chốt "vùng quyền, làm rộng" | organization QT-10 |
| T-05 | Mọi con số "agent đề xuất" nằm trong `core.setting` / `sales.threshold_set`, không hard-code | Chuyên gia: dùng thử rồi chỉnh | handoff mục 1 |
| T-06 | Trạng thái lưu dạng `text` + `CHECK`, không dùng enum | Dễ thêm trạng thái khi nghiệp vụ đổi | — |
| T-07 | Không xoá cứng dữ liệu nghiệp vụ; nhật ký thay đổi chung `core.audit_log` | Khoá thay vì xoá tài khoản; lưu ai sửa gì | organization QT-02, QT-07; documents QT-03 |
| T-09 | TypeScript toàn bộ: NestJS + Kysely + pg-boss, Next.js; migration SQL-first | Một ngôn ngữ cho một người + AI; xem architecture.md mục 2 | — |
| T-08 | Trợ lý AI đọc ERP qua một lớp công cụ (MCP) luôn kiểm quyền của người hỏi | AI không được thấy nhiều hơn người hỏi | ai-assistant QT-03, QT-05 |

## Câu hỏi phát sinh khi thiết kế

Đã ghi vào `domain/open-questions.md` (OQ-008 trở đi) để chuyên gia trả lời qua `/interview`.
