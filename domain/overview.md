# Tổng quan hệ thống

> Trạng thái: Nháp. Điền ở Giai đoạn 1 của buổi phỏng vấn (`/interview`).

## Mô tả ngắn
Công ty Eroc là một agency thương mại điện tử (Agency Ecommerce). Hệ thống giúp quản lý công việc nhân sự đang làm. Theo lời chuyên gia, hệ thống cần:

- Có dashboard thời gian thực (hoặc trễ ít) xem báo cáo bán hàng từ nhiều gian hàng do chính công ty vận hành trên Shopee, TikTok Shop, Lazada. Ngoài ra còn các báo cáo khác như tồn kho, B2B…
- Giao việc giữa các phòng ban, có cơ chế cấp quyền quản trị.
- Có các chức năng cơ bản của phòng Nhân sự.
- Lưu đường link tới ấn phẩm truyền thông, video… theo từng loại tài liệu.
- Tạo nhanh các văn bản lặp đi lặp lại theo biểu mẫu có sẵn.
- Có thể nối với Claude (qua MCP hoặc cách khác) để làm chatbot tra nhanh công việc có trong hệ thống.
- Kết nối với nguồn dữ liệu bên ngoài: phần mềm kế toán MISA, dữ liệu quảng cáo Meta (Facebook), bài đăng trên fanpage…
Về các gian hàng: có cả gian hàng của chính công ty và gian hàng vận hành cùng đối tác.

## Tổ chức
Khoảng 70 người. Ban Giám đốc điều phối trực tiếp 10 phòng ban:

1. Marketing (có đội Performance)
2. Kế toán
3. Vận hành (Operation)
4. Nội dung (Content)
5. Thiết kế (Design)
6. Phát trực tiếp
7. Chuỗi cung ứng (Supply Chain)
8. Phát triển kinh doanh (Business Development)
9. Kho (Warehouse)
10. Chăm sóc khách hàng (Customer Service)

Ngoài ra có phòng Video riêng, có trưởng phòng Video riêng; team Video hiện quản lý luôn các bạn Content (chuyên gia xác nhận 2026-12-04).
Booking KOL/KOC cũng là phòng riêng (chuyên gia xác nhận 2026-12-04).
Nhân sự (HR) là phòng riêng, hiện chỉ có 1 người (chuyên gia xác nhận 2026-12-04, OQ-009).

Mỗi phòng có 1 trưởng bộ phận. Riêng phòng Vận hành có thêm cấp Quản lý nhóm.

Trong phòng Vận hành (theo lời chuyên gia):
- Mỗi nhân viên phụ trách 1–2 brand.
- Mỗi brand có thể bán trên 1–3 nền tảng, trong số: Shopee, Facebook, TikTok Shop, B2B, Website bán lẻ. Brand cũng bán trên Lazada.

Ưu tiên khi làm theo từng giai đoạn: Shopee và TikTok Shop làm trước. Lazada có bán nhưng chưa ưu tiên cao.

Facebook: chốt đơn trên fanpage, hiện rất ít đơn. Fanpage dùng cho cả chăm sóc khách đã mua và bán lẻ.

## Cách đang làm hiện tại
- Team Chuỗi cung ứng dùng Excel offline.
- Team Marketing và Vận hành dùng Google Sheets.
- Kho thuê của Seven Seas Logistics (7Smarine), dùng phần mềm kho của bên đó.
- DingTalk là nơi lưu trữ cuối cùng mọi dữ liệu: file Excel báo cáo bán hàng tải từ sàn, file ads đối soát, invoice Facebook.
- Trao đổi công việc qua cả Zalo và DingTalk (phần mềm Trung Quốc), vì sếp là người Trung Quốc.

Khổ nhất:
- Mỗi người phải dùng cùng lúc nhiều ứng dụng, dễ sót tin nhắn.
- Việc ai người nấy làm, không biết việc của nhau.

## Vai trò người dùng
Trước mắt, những người dùng hệ thống là (không có đối tác bên ngoài):

| Vai trò | Là ai | Dùng hệ thống để làm gì |
|---|---|---|
| CEO | Chưa có | Chưa có |
| CFO | Chưa có | Chưa có |
| Giám đốc B2B | Chưa có | Chưa có |
| Giám đốc vận hành | Chưa có | Chưa có |
| Trưởng phòng Marketing | Chưa có | Chưa có |
| Nhân sự | Trưởng phòng và nhân viên phòng Nhân sự | Chưa có |
| Chăm sóc khách hàng | Trưởng phòng và nhân viên phòng Chăm sóc khách hàng | Chưa có |
| Dev | Người phụ trách triển khai hệ thống (cũng là chuyên gia được phỏng vấn) | Triển khai hạ tầng; là người duy nhất sửa dữ liệu đồng bộ quan trọng |

## Quy mô dữ liệu
Hệ thống cần cách lưu dữ liệu tốt, dùng được lâu dài. Ví dụ: riêng brand Anker bán khoảng 50.000 đơn hàng mỗi tháng.

## Ngôn ngữ
Hệ thống có 3 ngôn ngữ: tiếng Việt, tiếng Anh, tiếng Trung. Tiếng Anh là bản gốc, dịch sang hai ngôn ngữ còn lại.

## Thành công trông như thế nào
Sau 3 tháng:
- Nhân sự tiếp nhận và xử lý thông tin trong lúc làm việc nhanh hơn đáng kể.
- Nhân sự rảnh hơn, có thời gian làm những việc có giá trị cao.
