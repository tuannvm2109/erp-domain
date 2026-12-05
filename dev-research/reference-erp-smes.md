# Tham khảo kỹ thuật: repo ERP-SMEs ("Nhịp Vận Hành")

> Repo: `tiendat116/ERP-SMEs`, commit `1ef8c3d` (2026-11-28). Đọc ngày 2026-12-05.
> Nghiệp vụ rút ra từ repo này nằm ở `domain/references/erp-smes.md`; file này chỉ ghi phần kỹ thuật.
>
> ⚠️ **Repo không có file LICENSE** → mặc định không được phép sao chép mã. Chỉ học **cách làm**, tự viết lại; không copy file/đoạn code.

## 1. Tổng quan kỹ thuật

| | ERP-SMEs | Thiết kế của mình (`design/`) |
|---|---|---|
| Kiến trúc | Modular monolith, 2 process (api + worker) cùng 1 image | Giống: backend + job tách process |
| Backend | NestJS 11 + TypeScript, Prisma 6, ~285 endpoint | Đề xuất Python/Django (chưa chốt) |
| DB / hàng đợi | PostgreSQL 16 + Redis 7 (BullMQ) | PostgreSQL 16 (+ hàng đợi job) |
| Web | Next.js 15 + React 19 + Tailwind v4 + shadcn/ui, 24 trang | React + TypeScript |
| Triển khai | Docker Compose + Caddy (HTTPS tự động) + script backup Postgres | Docker Compose, sao lưu ra nhà cung cấp khác |
| Test | 67 unit test (logic thuần) + 121 e2e trên Postgres thật, có test IDOR | Test từ ví dụ QT-xx |

Đã chốt (2026-12-05, `design/architecture.md` T-09): **TypeScript toàn bộ**. Nhận xét cũ: stack TypeScript của repo này đã chứng minh làm được đủ các module tương tự ở quy mô ~50 người. Nếu muốn **đi nhanh bằng cách học theo cấu trúc repo này**, chọn NestJS + Prisma + Next.js là hợp lý; mô hình dữ liệu trong `design/schema/` không phụ thuộc ngôn ngữ. Cần chốt trước khi dựng code (xem mục 6).

## 2. Kết nối bên thứ ba có sẵn

### Shopee / TikTok / Lazada: **không có**
Tài liệu kiến trúc của repo ghi rõ: chưa có đặc tả API nên số liệu sàn nhập bằng cách **dán bảng** (`/metrics/import/*`), chưa có adapter tự động. → Không có gì để tham khảo cho F-01, F-02; vẫn theo `shopee.md`, `tiktok-shop.md`.

### Meta Ads (Marketing API): **có, đáng tham khảo** — `apps/api/src/modules/integrations/`
- Gọi `GET /act_<id>/insights` với `level=ad`, `time_increment=1` (mỗi ngày một dòng), lấy **7 ngày gần nhất mỗi lần chạy** vì Meta còn điều chỉnh số các ngày gần đây. → Áp dụng cho `raw.ads_daily`: upsert lại 7 ngày mỗi lần đồng bộ.
- Trường lấy: `ad_id, ad_name, campaign_id, campaign_name, date_start, spend, impressions, reach, inline_link_clicks, actions, action_values, video_thruplay_watched_actions`.
- Đọc `actions` / `action_values` theo danh sách loại hành động ưu tiên: tin nhắn (`onsite_conversion.messaging_conversation_started_7d`), lead (`lead`, `onsite_conversion.lead_grouped`, …), mua hàng (`purchase`, `omni_purchase`, `offsite_conversion.fb_pixel_purchase`).
- Phân trang theo `paging.next`, giới hạn số trang để không chạy vô tận.
- Dùng Graph API **v21.0** (cần kiểm tra phiên bản hiện hành trước khi code).
- Chạy theo lịch 07:30 hằng ngày; Fanpage (reach, tương tác, follow) 07:35, gom theo tuần.
- Dữ liệu từ API và từ file CSV xuất từ Ads Manager đi chung **một hàm lưu** → nhập tay và đồng bộ không lệch nhau. → Giống nguyên tắc `source` trong `design/data-contract.md`.

### Quy ước tên chiến dịch / quảng cáo — `metrics/ads-engine.ts`
- Tên chiến dịch `MẢNG_MỤCĐÍCH_CHỦĐỀ_YYMM` (VD `B2C_MESS_TBGTR_2611`), có hàm tách tên kèm cờ "đúng quy ước hay không".
- Tên quảng cáo bắt đầu bằng **mã bài** (+ biến thể `_V2`) → tự gắn chi phí quảng cáo vào bài; quảng cáo không tách được mã thì vào danh sách "chưa gắn bài".
- Eroc đã chốt `BRAND_MẢNG_MỤCĐÍCH_SẢNPHẨM_YYMM` (advertising QT-02) — chính là quy ước này thêm mã brand ở đầu. Cần thêm vào `design/`: cột `content_code` cho quảng cáo và danh sách "chưa gắn bài" (F-12).

### Google Drive — `integrations.service.ts`
- Đăng nhập bằng **service account** (tự ký JWT RS256, không dùng SDK), tự tạo cây thư mục `YYYY.MM/<mã bài>_<tên>/{Nhap,Final}`.
- **Upload resumable**: server chỉ tạo phiên tải lên, trình duyệt gửi file thẳng tới Google → video lớn không đi qua server.
- Hữu ích cho F-31 (link ấn phẩm) và brief: hệ thống có thể tự tạo thư mục Drive cho mỗi brief thay vì người dùng dán link.

### Trợ lý AI — `engagement/assistant.service.ts`
- Gọi thẳng Messages API của Anthropic với 4 công cụ (KPI marketing, báo cáo kinh doanh, việc đang chờ, cảnh báo ads); **công cụ chạy bằng quyền của người hỏi** nên AI không thấy hơn người đó — đúng cách `design/permissions.md` mục 4 đã chọn.
- Tối đa 5 vòng gọi công cụ, cắt kết quả công cụ ở 50.000 ký tự, giữ 20 tin gần nhất.
- **Không đếm token, không tính chi phí, không có trần ngân sách** → chưa đáp ứng F-30 và yêu cầu "có đếm token" trong ghi chú chuyên gia. Thiết kế của mình đã có `ai.query_log` (token, chi phí) và `ai.monthly_budget`.
- Không phải MCP: công cụ khai báo trực tiếp trong code. Mình đề xuất MCP server để Claude (và sau này Claude Code / app khác) dùng chung bộ công cụ.

### Lưu bí mật tích hợp
Token tích hợp mã hoá **AES-256-GCM**, khoá 32 byte để trong biến môi trường, API không bao giờ trả bí mật ra ngoài, chỉ trả "đã cấu hình hay chưa". → Áp dụng cho token Shopee/TikTok/Meta và `platform.shop_credential`.

## 3. Bộ máy duyệt — `core/approval-flow.types.ts`, `core/approval.service.ts`

Ý tưởng nên bổ sung vào `design/approval-engine.md` (sau khi chuyên gia trả lời OQ-019):
- Mỗi bước khai báo **cách tìm người duyệt**: quản lý trực tiếp / trưởng phòng / theo vai phân công (VD "kế toán trưởng") / người cố định.
- **Bước có điều kiện** theo dữ liệu đơn (VD `amount > 0` thì thêm Kế toán trưởng; người gửi là quản lý thì thêm Giám đốc).
- Người gửi tự động bị loại khỏi bước của chính mình; bước không còn ai thì bỏ qua; người duyệt nghỉ việc thì bỏ qua; hết người thì chuyển Giám đốc.
- Luồng duyệt lưu dạng JSON trong bảng mẫu luồng (seed được, sửa không cần migration).
- Biểu mẫu đơn mô tả bằng **JSON Schema** + mã đơn `PREFIX-YYMM-NNN` (bảng đếm số theo tháng, an toàn khi nhiều người tạo cùng lúc) + bản in.

## 4. Chỉ số & "Việc của tôi"

- **Trạng thái theo nhịp thời gian** (`metrics/metric-engine.ts`, hàm pace): chỉ số thường so với `target × tỉ lệ thời gian đã qua`; chỉ số "càng thấp càng tốt" (CP/DS) so thẳng với target; chỉ số ngân sách so % đã tiêu với % thời gian; có dải "gần đạt" 10%. Ra 4 trạng thái: tốt / gần / chậm / không có số. → Dùng cho bảng KPI chung (F-38) nếu chuyên gia đồng ý (OQ-016).
- Dự báo cuối kỳ tuyến tính theo tốc độ hiện tại — giống `run_rate` trong `design/metrics.md`.
- Kiểm tra số lạ trước khi lưu khi nhập tay (giảm mạnh so với kỳ trước…).
- **"Việc của tôi"** (`core/my-inbox.registry.ts`): mỗi module đăng ký một hàm trả về các mục cần làm của người dùng (loại, tiêu đề, hạn, lý do "Được giao" / "Chờ bạn duyệt"); trang gộp lại, quá hạn lên đầu rồi theo hạn. → Cùng ý với view `access.v_pending_items`, nhưng làm ở tầng ứng dụng dễ mở rộng hơn; nên làm theo cách này khi code.

## 5. Job nền (`jobs/job-schedule.ts`)

13 job theo lịch giờ Việt Nam, đáng chú ý: đồng bộ Meta 07:30, bản tin sáng 08:30 cho từng người, gom thông báo thường thành tin bot lúc 12:00 và 16:00, quét mỗi giờ (việc liên phòng > 24h, ads ngừng chi…), sinh việc lặp lại, nhắc nhập số trước 17:00. API không chạy job nên nhân bản API an toàn; job có khoá trong Redis để không chạy trùng.

## 6. Việc cần quyết định

| Quyết định | Gợi ý |
|---|---|
| ~~Ngôn ngữ backend~~ — đã chốt TypeScript (T-09) | Nếu muốn học theo cấu trúc repo này và giao diện "Nhịp Vận Hành" chuyên gia đã quen → **TypeScript/NestJS + Next.js**. Phần tính chỉ số/cảnh báo viết bằng TypeScript cũng được; ingestion có thể vẫn là Python. |
| Dùng lại giao diện | Repo dùng 2 template mã nguồn mở giấy phép MIT (Studio Admin, next-shadcn-dashboard-starter) + shadcn/ui → **các template đó dùng lại được hợp pháp**; phần code riêng của repo thì không. |
