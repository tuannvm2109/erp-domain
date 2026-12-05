# Tài liệu tham khảo: hệ thống "Nhịp Vận Hành" (repo ERP-SMEs)

> Nguồn: repo `tiendat116/ERP-SMEs` (commit `1ef8c3d`, 2026-11-28) do chuyên gia gửi ngày 2026-12-05, kèm ghi chú "Mô tả ERP tương đồng".
> Đây là mã nguồn của giao diện tham khảo đầu tiên (ảnh chụp màn hình "Nhịp Vận Hành"). Hệ thống đó làm cho một doanh nghiệp
> kiểu spa/mỹ phẩm (bán B2C qua Facebook nhắn tin, B2B qua đại lý), **không phải nghiệp vụ của Eroc**.
>
> **Đây không phải nghiệp vụ đã chốt.** Chỉ dùng để gợi ý câu hỏi. Mọi điểm muốn áp dụng phải được chuyên gia xác nhận
> qua `/interview` (xem các OQ-015 trở đi trong `open-questions.md`).

## 1. Ghi chú của chuyên gia (tóm tắt nguyên ý)

| Mục trong hệ thống tham khảo | Chuyên gia ghi | Vùng của mình | Tình trạng |
|---|---|---|---|
| Tổng quan → Việc của tôi | Có danh sách việc cần làm; có **dashboard KPI chung cả công ty** để mọi người cùng theo dõi tiến độ bán hàng; có nút "xem chi tiết" để đi sâu; dashboard **bật/tắt được** | `tasks`, `reporting` | Mới → F-38, OQ-016 |
| Tổng quan → Thông báo | (giữ) | `communication` | Đã có |
| Công việc → Việc | Tương đồng; công ty trước giờ giao việc bằng miệng, người được giao tự xử lý, xong là được | `tasks` | Đã có; OQ-017 hỏi về các phần mở rộng |
| Công việc → Dự án | Dự án ngắn hạn, nằm ngoài các việc lặp đi lặp lại; đổi từ ngữ sang kiểu TMĐT (hệ thống tham khảo đang dùng từ ngữ spa) | `tasks` | Đã có (VD "Sale 12.12 Anker") |
| Công việc → Chờ duyệt | (giữ) | `approval` | Đã có |
| Công việc → Đơn từ | Làm cơ bản luôn; hiện mọi đơn từ dùng DingTalk; xa hơn kết nối API DingTalk: một bên chạy, bên kia lưu thông tin | `hr`, `integrations` | Đã có; OQ-018 hỏi danh sách đơn |
| Marketing → Nội dung, Order media | OK | `marketing-content` | Đã có |
| Marketing → Nhập số liệu | Là dữ liệu đồng bộ từ công cụ lấy dữ liệu Shopee / TikTok / Facebook Ads…; **chỉ xem số liệu, không cho nhập thủ công** | `marketplace-data`, `reporting` | Mới; có thể mâu thuẫn → OQ-015 |
| Marketing → Báo cáo | (giữ); có thể mở rộng thêm tính năng vì 2 team dùng chính là **Marketing và Vận hành sàn** | `reporting` | Đã có |
| Nhóm menu "Vận hành" (Chấm công, Thu chi, Kho vận) | **Đổi tên nhóm thành "Hoạt động"**; 3 nghiệp vụ này đang dùng DingTalk, trước mắt làm cơ bản, vẫn dùng DingTalk | `hr`, `finance`, `warehouse` | Ghi nhận cho giao diện |
| Trao đổi → Bảng tin, Trò chuyện | (giữ) | `communication` | Đã có (F-37) |
| Mở rộng → Agentic AI | Cắm được cổng MCP với Claude để hỗ trợ chat, **có đếm token** | `ai-assistant`, `platform` | Đã có (F-22, F-30) |

### Cấu trúc menu chuyên gia muốn (suy từ ghi chú)

```
Tổng quan      : Việc của tôi (việc cần làm + KPI chung công ty), Thông báo
Công việc      : Việc, Dự án, Chờ duyệt, Đơn từ
Marketing + Vận hành sàn : Nội dung, Order media, Số liệu (chỉ xem), Báo cáo
Hoạt động      : Chấm công, Thu chi, Kho vận
Trao đổi       : Bảng tin, Trò chuyện
Mở rộng        : Trợ lý AI (MCP + Claude, đếm token)
```

## 2. Hệ thống tham khảo có gì mà tài liệu của mình chưa nhắc

Chỉ liệt kê để chuyên gia chọn; **không tự thêm vào nghiệp vụ**.

| Mảng | Có trong hệ thống tham khảo | Đã hỏi ở |
|---|---|---|
| Việc | Danh sách phần việc con (checklist) trong một việc; người phối hợp; việc lặp lại theo lịch; việc cần duyệt kết quả; mẫu việc; giao việc hàng loạt | OQ-017 |
| Dự án | Mục tiêu, mốc, Gantt theo tuần, ngân sách, ghim dự án cho cả công ty | OQ-017 |
| Duyệt | Bước có điều kiện (VD có số tiền thì thêm Kế toán trưởng); người gửi không bao giờ tự duyệt bước của mình; người duyệt đã nghỉ việc thì bỏ qua; không còn ai duyệt thì chuyển Giám đốc | OQ-019 |
| Đơn từ | 10 loại: nghỉ phép, đi muộn, ra ngoài/về sớm, làm thêm, công tác, tờ trình, mua văn phòng phẩm, xin nghỉ việc, cập nhật thông tin cá nhân, xin giấy xác nhận công tác; mỗi đơn có mã (VD `NP-2611-001`) và bản in | OQ-018 |
| KPI chung | Bảng chỉ số tháng có trạng thái "Tốt / Gần đạt / Chậm / Thiếu số" so với **nhịp thời gian** (đã qua 40% tháng thì kỳ vọng đạt 40% target) | OQ-016 |
| Quảng cáo | Tên chiến dịch `MẢNG_MỤCĐÍCH_CHỦĐỀ_YYMM` (Eroc đã chốt thêm mã brand ở đầu); tên quảng cáo bắt đầu bằng mã bài để tính chi phí theo bài | Đã chốt (advertising QT-02) |
| Gắn kết | Điểm thưởng & đổi quà, huy hiệu, chuỗi ngày, khảo sát ẩn danh, họp tuần & OKR | Chưa hỏi (chuyên gia không nhắc trong ghi chú) |

## 3. Không có trong hệ thống tham khảo

- **Không có kết nối Shopee / TikTok / Lazada**: số liệu sàn ở đó nhập bằng cách dán bảng. Phần lấy dữ liệu sàn của Eroc phải tự xây (xem `dev-research/`).
- Không có cảnh báo theo shop kiểu R1–R10, không có mốc so sánh theo thứ trong tuần, không có kho mật khẩu shop.
