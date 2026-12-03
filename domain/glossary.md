# Từ điển thuật ngữ

Mỗi khái niệm chỉ có **một** tên trong code. Agent và dev phải dùng đúng cột "Tên trong code".

| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với | Vùng | Trạng thái |
|---|---|---|---|---|---|---|
| _(VD) Đơn nghỉ phép_ | _`LeaveRequest`_ | _Yêu cầu nghỉ làm có hưởng/không hưởng lương, cần quản lý duyệt_ | _Chị Lan xin nghỉ 2 ngày 10–11/12 để đi khám_ | _Đơn đề xuất (không liên quan ngày nghỉ)_ | _Đơn từ_ | _Nháp_ |
| Nhân viên | `Employee` | Người làm việc trong công ty, có tài khoản đăng nhập hệ thống | Chưa có | | Tổ chức | Nháp |
| Quản lý trực tiếp | `directManager` | Người quản lý ngay trên một nhân viên: trưởng bộ phận, hoặc Quản lý nhóm ở phòng Vận hành. Là người giao brand và thêm quyền | Chưa có | Trưởng bộ phận | Tổ chức | Nháp |
| Trưởng bộ phận | `DepartmentHead` | Người đứng đầu một phòng ban. Mỗi phòng có 1 trưởng bộ phận | Chưa có | Quản lý nhóm | Tổ chức | Nháp |
| Content | `Content` (phòng) | Phòng Nội dung, làm về viết bài. Thường gọi là Content | Chưa có | Video (phòng/nhóm làm video, có trưởng phòng Video riêng) | Tổ chức | Nháp |
| Trưởng phòng Video | `VideoHead` | Người đứng đầu mảng video, duyệt order media. Có thể là vị trí riêng, hoặc do trưởng phòng Marketing kiêm | Chưa có | Trưởng phòng Content | Tổ chức, Duyệt | Nháp |
| Kế toán trưởng | `ChiefAccountant` | Người đứng đầu phòng Kế toán; duyệt các việc liên quan tới tiền cùng CFO và CEO | Chưa có | CFO | Tổ chức, Duyệt | Nháp |
| Quản lý nhóm | `TeamManager` | Cấp quản lý dưới trưởng bộ phận, hiện chỉ có ở phòng Vận hành | Chưa có | Trưởng bộ phận | Tổ chức | Nháp |
| Brand | `Brand` | Nhãn hiệu mà nhân viên Vận hành phụ trách bán. Mỗi nhân viên phụ trách 1–2 brand. Một brand thường có 1–3 shop trên các sàn, có thể nhiều shop trên cùng một sàn | Anker | Shop (gian hàng) | Vận hành | Nháp |
| B2B (phòng) | `BusinessDevelopment` | Phòng Phát triển kinh doanh: bán sỉ sản phẩm của các nhãn hàng công ty có sang chuỗi bán lẻ | Bán cho Thế Giới Di Động, CellphoneS | Nền tảng B2B của brand (chưa rõ có phải cùng một thứ) | Tổ chức | Nháp |
| Shop (gian hàng) | `Shop` | Gian hàng của một brand trên một sàn (Shopee, TikTok Shop, Lazada). Một brand có thể có nhiều shop, kể cả nhiều shop trên cùng một sàn | Anker có 2 shop trên Shopee: Anker 1, Anker 2 | Brand | Dữ liệu sàn | Nháp |
| Nền tảng | `SalesChannel` | Nơi một brand được bán: Shopee, Facebook, TikTok Shop, Lazada, B2B, Website bán lẻ. Mỗi brand có 1–3 nền tảng | Chưa có | Sàn thương mại điện tử | Vận hành | Nháp |
| Thống nhất dữ liệu | `DataReconciliation` | Bước Dev hoặc trưởng phòng thay số nhập tay (nhập từ file Excel khi đồng bộ lỗi) bằng số chuẩn trên dashboard | Chưa có | Đối soát ví (tiền về ví) | Dữ liệu sàn | Nháp |
| Lỗi đồng bộ | `SyncFailed` | Trạng thái khi lấy dữ liệu từ sàn đã thử lại 3 lần vẫn lỗi; cần người xử lý tay | Shop Anker Shopee bị đăng xuất, 09:00 vẫn lỗi | | Dữ liệu sàn | Nháp |

## Thuật ngữ cần chuyên gia định nghĩa

Phác từ giao diện tham khảo, chưa có định nghĩa:

- Việc / Việc đang chờ bạn (có phải là khái niệm chung gom việc, bài viết, order, văn bản?)
- Dự án
- Chờ duyệt
- Đơn từ
- Nội dung / Bài viết / Bài đã đăng
- Order media
- Nhập số liệu
- Chỉ số tháng, Mục tiêu, trạng thái "Tốt" / "Thiếu số"
- B2C, Data B2B, Giá data, CP/DS
- Chuỗi ngày có việc xong
- Ấp trứng
- Bộ thẻ
- Khóa học bắt buộc
- Góc của tôi
- Sự kiện (VD: "Sự kiện ra mắt dòng phục hồi")

Nêu trong danh sách tính năng (2026-12-03), chưa có định nghĩa:

- Soi shop
- Hiểu shop mỗi ngày
- Target tháng (có phải giống "Mục tiêu" ở trên?)
- GMV Max, chiến dịch GMV Max
- ROAS
- Live, Video, Affiliate (trong dữ liệu Shopee)
- Tiền về ví, đối soát ví
- Nhịp vận hành
- Order media, lịch quay
- Chế độ Tư vấn
- SOP, chính sách brand, phí sàn
- Ngân sách phòng ban, đề nghị thanh toán, tạm ứng
- Phiếu quà tặng
- Plan marketing
- Xin chi phí (có khác đề nghị thanh toán, tạm ứng không?)
- Phiếu nhập/xuất, đơn mua hàng, trả hàng
