# Kiến trúc

## 1. Các khối

```mermaid
flowchart LR
    subgraph Ngoài["Nguồn bên ngoài"]
        SP[Shopee API]
        TT[TikTok Shop / Business API]
        AD[Meta / Google Ads API]
        SS[Phần mềm kho Seven Seas]
        XL[File Excel nhập tay]
    end

    subgraph Ingest["Công cụ lấy dữ liệu (ingestion)"]
        CON[Connector từng nguồn<br/>lịch 07:30, theo giờ, thử lại 3 lần]
    end

    subgraph DB["PostgreSQL"]
        RAW[(raw<br/>dữ liệu thô)]
        BIZ[(core, access, approval, work,<br/>content, ads, kpi, hr, finance,<br/>comm, ai, platform, integration)]
        SALES[(sales<br/>chỉ số, cảnh báo)]
    end

    subgraph App["ERP"]
        API[Backend API<br/>kiểm quyền mọi request]
        JOB[Job tính toán<br/>chỉ số, cảnh báo, tự huỷ đơn, trễ hạn]
        WEB[Web app 3 ngôn ngữ]
        MCP[Lớp công cụ cho AI<br/>MCP, kiểm quyền người hỏi]
        OUT[Hộp thư đi<br/>Zalo Bot, DingTalk]
    end

    CLAUDE[Claude API]
    ZALO[Zalo nhóm brand]
    DT[DingTalk]

    SP & TT & AD & SS --> CON --> RAW
    XL -->|nhập khi đồng bộ lỗi| API --> RAW
    RAW --> JOB --> SALES
    WEB <--> API <--> BIZ
    API --> SALES
    MCP <--> API
    MCP <--> CLAUDE
    JOB --> OUT --> ZALO & DT
```

| Khối | Việc | Ghi chú |
|---|---|---|
| **Ingestion** | Gọi API sàn, ads, Seven Seas; ghi `raw` theo [data-contract.md](data-contract.md); ghi `raw.sync_run` | Chạy riêng (process/container riêng), ERP không phụ thuộc. Viết lại công cụ hiện có của chuyên gia theo hợp đồng này |
| **Backend API** | Mọi nghiệp vụ; kiểm quyền theo [permissions.md](permissions.md) ở mọi endpoint | Một ứng dụng chia module theo schema (modular monolith), không tách microservice |
| **Job tính toán** | Sau mỗi lần đồng bộ: tính `sales.shop_daily_metric` → cảnh báo → bản tin. Định kỳ: tự huỷ đơn duyệt quá hạn, chuyển việc trễ hạn, nhắc trước hạn, báo ngưỡng AI, sao lưu | Hàng đợi job đơn giản (chạy trên Postgres hoặc Redis) |
| **Web app** | Giao diện, tiếng Anh là bản gốc, dịch vi/zh | Chỉ dịch giao diện; nội dung người dùng nhập giữ nguyên |
| **Lớp công cụ AI (MCP)** | Đưa cho Claude các công cụ đọc dữ liệu (doanh số, việc, tài liệu); mỗi công cụ gọi qua Backend API bằng danh tính người hỏi | Ghi `ai.query_log`, tính chi phí vào ngân sách tháng |
| **Hộp thư đi** | Gửi tóm tắt 08:30 qua Zalo Bot; gửi 3 file tháng lên DingTalk | Ghi `integration.outbound_message`, lỗi thì báo người phụ trách triển khai |

## 2. Công nghệ (đã chốt 2026-12-05 — quyết định T-09)

Tiêu chí: **một người cùng AI viết và vận hành được**; nhiều màn hình CRUD + phân quyền + dashboard; tính toán chỉ số ở mức vừa phải (vài trăm nghìn đơn/tháng).

| Phần | Chọn | Vì sao |
|---|---|---|
| Ngôn ngữ | **TypeScript cho toàn bộ** (backend, job, ingestion, web) | Một ngôn ngữ, chung kiểu dữ liệu giữa API và giao diện; kiểu chặt giúp AI viết code ít lỗi hơn; hệ thống tham khảo ERP-SMEs đã chứng minh stack này đủ cho các module tương tự |
| Backend + job | **NestJS** (modular monolith), 2 process cùng image: `api` và `worker` | Chia module rõ theo vùng nghiệp vụ, có guard để kiểm quyền mọi endpoint |
| Database | **PostgreSQL 16**, migration **SQL-first** từ `design/schema/` | Schema đã kiểm bằng SQL thật; giữ SQL là nguồn gốc, không để ORM sinh lại |
| Truy vấn | **Kysely** (query builder có kiểu, sinh kiểu từ database) | Hợp với SQL-first, nhiều schema Postgres, truy vấn báo cáo phức tạp viết được tự nhiên |
| Hàng đợi job | **pg-boss** (hàng đợi chạy trên chính Postgres) | Không cần thêm Redis ở bản đầu; ít thứ phải vận hành |
| Ingestion | TypeScript, module riêng trong cùng repo, chạy process `ingest` riêng, chỉ có quyền ghi schema `raw` | Gọi API sàn bằng HTTP + ký HMAC, không cần SDK |
| Web | **Next.js + React + Tailwind + shadcn/ui** | Dashboard, biểu đồ, kanban; template admin mã nguồn mở MIT dùng được |
| Đa ngôn ngữ | next-intl (vi, en, zh) | overview: 3 ngôn ngữ |
| AI | Claude API (Haiku: mức Đơn giản; Sonnet: chuyên nghiệp) qua **MCP server** viết bằng TypeScript SDK | Đếm token, tính chi phí vào `ai.query_log` |
| Test | Vitest (logic thuần: cảnh báo, công thức) + test API trên Postgres thật | Ví dụ QT-xx → test case |
| Triển khai | Docker Compose + Caddy (HTTPS tự động) trên 1 cloud server VN | Xem [infrastructure.md](infrastructure.md) |

Bỏ phương án Python/Django đề xuất trong bản v0.1: lợi thế pandas không cần thiết ở quy mô này, còn hai ngôn ngữ (Python backend + TypeScript web) làm tăng công bảo trì cho một người.

## 3. Thứ tự làm đề xuất

Theo mức ưu tiên trong `domain/features.md` và phụ thuộc giữa các vùng:

| Đợt | Nội dung | Tính năng | Vì sao trước |
|---|---|---|---|
| 0 | Dựng khung: database, đăng nhập, tổ chức, brand/shop, phân quyền, cấu hình, audit | F-21 (phần quyền) | Mọi vùng khác dựa vào |
| 1 | Ingestion Shopee + TikTok theo hợp đồng `raw`, **chạy ngầm sớm** để tích luỹ lịch sử (R5 cần 90 ngày; Shopee Ads chỉ giữ ~180 ngày) | F-01, F-02 | Dữ liệu cần thời gian tích luỹ |
| 2 | Dashboard & cảnh báo: chỉ số, R1–R10, trang shop, target, dự báo; bản tin + Zalo Bot | F-04..F-09 | Giá trị lớn nhất, chuyên gia đã có báo cáo mẫu để so |
| 3 | Bộ máy duyệt + thông báo + việc đang chờ bạn | F-21, F-14 | Nền cho các vùng sau |
| 4 | Quảng cáo (chi phí mọi nền tảng, ngân sách, vượt ngân sách, cảnh báo theo giờ) | F-10, F-12, F-13, F-14 | Dùng dữ liệu đợt 1 + duyệt đợt 3 |
| 5 | Công việc, Marketing & nội dung, Tài liệu (link ấn phẩm) | F-15, F-16, F-31 | "Phải có nhưng chưa ưu tiên cao" |
| 6 | Nhân sự (chấm công, đơn từ, bảng công, ứng viên), KPI, bảng tin | F-17, F-18, F-37 (bảng tin) | |
| 7 | Trợ lý AI (MCP, hỏi số liệu, tài liệu nội bộ, tư vấn, nháp), kho mật khẩu, ngân sách AI | F-22..F-25, F-29, F-30 | Cần dữ liệu các đợt trước |
| 8 | Seven Seas, DingTalk, tồn kho, B2B; sau đó Thu chi, MISA, biểu mẫu | F-34, F-35, F-19, F-33, F-32 | Phụ thuộc bên ngoài / đã có MISA |

## 4. Đa ngôn ngữ

Giao diện có 3 ngôn ngữ (vi, en, zh), tiếng Anh là bản gốc (overview). Thiết kế: chuỗi giao diện trong file dịch;
danh mục cấu hình (tên quyền, loại đơn, tiêu chí KPI…) lưu tiếng Việt ở cột `name`, khi cần dịch thì thêm cột
`name_i18n jsonb`. Nội dung người dùng nhập (tên việc, brief, bình luận) không dịch.

## 5. Bảo mật

- Mật khẩu shop mã hoá ở tầng ứng dụng, khoá giữ ngoài database (`platform.shop_credential`); mỗi lần xem ghi log.
- Mức bảo mật Chung / Phòng ban / Mật (`access.confidentiality`) áp cho tài liệu, đơn duyệt, và cho mọi câu trả lời của AI.
- Lương: chỉ nhân viên đó, Kế toán, Nhân sự, BGĐ (quyền `PAYROLL.VIEW`).
- Truy cập chấm công chỉ từ mạng công ty (`hr.work_schedule.office_networks`).
