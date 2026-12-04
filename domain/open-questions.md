# Câu hỏi chưa trả lời

Ai cũng được thêm câu hỏi (dev, agent, reviewer). Chỉ chuyên gia nghiệp vụ trả lời.
Sau khi trả lời: cập nhật tài liệu vùng liên quan, rồi chuyển câu hỏi xuống mục "Đã trả lời".

## Định dạng

```
### OQ-001: [câu hỏi ngắn]
- Vùng: [tên vùng]
- Người hỏi: [dev / agent / review] — [ngày]
- Ngữ cảnh: [đang làm gì thì gặp]
- Câu hỏi: [hỏi bằng tiếng Việt đời thường, kèm ví dụ cụ thể nếu được]
- Trả lời: _(chuyên gia điền)_
```

## Đang mở

### OQ-007: Máy chủ thuê ngoài hay đặt tại công ty?
- Vùng: Nền tảng
- Người hỏi: agent (phỏng vấn) — 2026-12-04
- Ngữ cảnh: mục 10 vùng Nền tảng. Chuyên gia chưa quyết, nhờ dev đề xuất.
- Câu hỏi: Hệ thống chạy trên máy chủ thuê theo tháng (đám mây) hay máy đặt tại công ty? Dev đề xuất kèm chi phí, ưu nhược điểm để chuyên gia chọn.
- Trả lời:

## Đã trả lời

### OQ-006: Team Booking KOL/KOC và Trưởng Affiliate thuộc phòng nào?
- Đã trả lời một phần (2026-12-04): Booking KOL/KOC là phòng riêng.
- Vùng: Tổ chức, Dashboard & báo cáo
- Người hỏi: agent (phỏng vấn) — 2026-12-04
- Ngữ cảnh: chuyên gia cho biết có Trưởng Affiliate riêng, thuộc team Booking KOL/KOC. Danh sách 10 phòng ban trong `overview.md` chưa có team này.
- Câu hỏi: Team Booking KOL/KOC nằm trong phòng nào (ví dụ Marketing)? Trưởng Affiliate có ngang trưởng bộ phận không?
- Trả lời (2026-12-04): Booking KOL/KOC là phòng riêng; Trưởng Affiliate chính là trưởng phòng này. Không có phòng Affiliate riêng. Điều chỉnh tỷ lệ affiliate trên sàn do nhân viên Vận hành quyết định.

### OQ-005: "Video team" thuộc phòng nào?
- Thêm (2026-12-04): team Video hiện quản lý luôn các bạn Content. Vẫn chưa rõ team Video nằm trong phòng nào trong 10 phòng.
- Thêm (2026-12-03): có thể có vị trí trưởng phòng Video riêng, song song trưởng phòng Content; hoặc trưởng phòng Marketing kiêm. Vẫn chưa rõ Video là phòng riêng hay thuộc phòng nào.
- Đã trả lời một phần (2026-12-03): B2B là phòng Phát triển kinh doanh, bán sỉ sang chuỗi bán lẻ (Thế Giới Di Động, CellphoneS…).
- Vùng: Tổ chức
- Người hỏi: agent (phỏng vấn) — 2026-12-03
- Ngữ cảnh: Khi xếp người dùng cho F-34 và F-03, chuyên gia nhắc "B2B (cả phòng)" và "Video team". Danh sách 10 phòng ban không có hai tên này.
- Câu hỏi: "Video team" là một nhóm trong phòng nào (Nội dung, Thiết kế, Marketing…) hay là phòng riêng?
- Trả lời (2026-12-04): Video là phòng riêng, có trưởng phòng Video riêng. Đã ghi vào `overview.md` và `contexts/organization/`.

### OQ-001: "Việc đang chờ bạn" gồm những gì?
- Vùng: Công việc, Duyệt
- Người hỏi: dev — 2026-12-03
- Ngữ cảnh: Màn hình tổng quan ghi "Gồm việc, bài viết, order, văn bản".
- Câu hỏi: Đây là 4 loại hoàn toàn khác nhau chỉ được hiển thị chung một chỗ, hay chúng có chung một cách xử lý (cùng có người phụ trách, hạn chót, trạng thái, duyệt)?
- Trả lời (2026-12-04): Bốn loại khác nhau hoàn toàn, mỗi loại có cách xử lý riêng; chỉ hiện chung một danh sách cho tiện nhìn. Đã ghi vào `glossary.md` (Việc đang chờ bạn).

### OQ-004: Hệ thống mới và DingTalk trao đổi dữ liệu theo chiều nào?
- Vùng: Kết nối bên ngoài
- Người hỏi: agent (phỏng vấn) — 2026-12-03
- Ngữ cảnh: F-35. Hiện DingTalk là nơi lưu trữ cuối cùng các file Excel báo cáo từ sàn, file ads đối soát, invoice Facebook.
- Câu hỏi: Sau khi có hệ thống mới, (a) hệ thống lấy các file trên DingTalk về để đọc số liệu, (b) hệ thống tự gửi báo cáo/file lên DingTalk để lưu, hay (c) cả hai? DingTalk có tiếp tục là nơi lưu trữ cuối cùng không?
- Trả lời (2026-12-04): (c) cả hai chiều. DingTalk vẫn là nơi lưu trữ cuối cùng vì công ty mẹ ở bên Trung Quốc. Đã ghi vào `contexts/integrations/` QT-01.

### OQ-002: Cơ chế duyệt có dùng chung không?
- Vùng: Duyệt
- Người hỏi: dev — 2026-12-03
- Ngữ cảnh: Mục "Chờ duyệt" xuất hiện cho nhiều loại đối tượng.
- Câu hỏi: Đơn nghỉ, bài viết, order media, phiếu chi… có duyệt theo cùng một kiểu (số cấp duyệt, người duyệt, trả về) không, hay mỗi loại một kiểu riêng?
- Trả lời (2026-12-03): Không cùng một kiểu. Chi tiết đã ghi ở `contexts/approval/README.md` (QT-01 đến QT-09). Ghi chú ban đầu: mỗi loại có người duyệt khác nhau: đơn nghỉ phép do quản lý trực tiếp và Nhân sự; bài viết, media, ads do quản lý, có thể cấp quyền cho nhân viên tự duyệt. Quy trình hiện tại nằm trên DingTalk. Xem `contexts/approval/README.md`.

### OQ-003: Nền tảng "Facebook" là bán hàng theo kiểu nào?
- Vùng: Vận hành
- Người hỏi: agent (phỏng vấn) — 2026-12-03
- Ngữ cảnh: Danh sách nền tảng bán của brand có "Facebook". Phần kết nối dữ liệu lại nhắc quảng cáo Meta và bài đăng fanpage.
- Câu hỏi: Bán trên Facebook là chốt đơn qua fanpage hoặc tin nhắn, hay có gian hàng riêng? Doanh số bán qua Facebook có cần lên báo cáo bán hàng như Shopee và TikTok Shop không?
- Trả lời: Chốt đơn trên fanpage, hiện rất ít đơn. Fanpage dùng cho cả chăm sóc khách đã mua và bán lẻ. Phần doanh số Facebook có lên báo cáo bán hàng hay không: chưa trả lời. (2026-12-03)

