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
- Đề xuất của dev (2026-12-04, chi tiết `design/infrastructure.md`): **thuê máy chủ đám mây tại Việt Nam** (8 CPU, 16 GB RAM, khoảng 1–2,5 triệu đồng/tháng), sao lưu mỗi đêm sang một nơi khác. Lý do: không lo mất điện, mất mạng ở văn phòng; sếp và nhân viên ở xa vẫn vào được; không tốn tiền mua máy. Máy vẫn là máy riêng của Eroc, chỉ Eroc có quyền.
- Trả lời:

### OQ-015: "Số liệu chỉ xem, không nhập tay" áp dụng tới đâu?
- Vùng: Dữ liệu sàn, Dashboard & báo cáo, KPI
- Người hỏi: dev — 2026-12-05 (từ ghi chú "Mô tả ERP tương đồng", `references/erp-smes.md`)
- Ngữ cảnh: Ghi chú của anh/chị nói mục số liệu chỉ để xem, không cho nhập thủ công. Nhưng tài liệu đang có 3 chỗ cho nhập: (a) khi đồng bộ sàn lỗi, quản lý tải file Excel từ sàn lên (Dữ liệu sàn QT-02); (b) số B2B lấy từ file Excel của phòng B2B (OQ-014); (c) KPI tiêu chí khác, trưởng nhóm nhập số thực tế (KPI QT-03).
- Câu hỏi: "Không nhập tay" nghĩa là không ai được gõ từng con số vào ô. Vậy 3 chỗ trên giữ hay bỏ? Ví dụ: Shopee lỗi 2 ngày thì quản lý có được tải file Excel của Shopee lên để dashboard có số không?
- Trả lời:

### OQ-016: Bảng KPI chung cả công ty trên trang "Việc của tôi" gồm những gì?
- Vùng: Dashboard & báo cáo, Công việc (F-38)
- Người hỏi: dev — 2026-12-05
- Ngữ cảnh: Ghi chú muốn trang "Việc của tôi" có bảng KPI chung để cả công ty theo dõi tiến độ bán hàng, có nút xem chi tiết, bật/tắt được. Hệ thống tham khảo đang hiện 8 ô: Doanh số B2C, CP/DS B2C, Doanh số B2B, Data B2B, Giá data B2B, Khách mới B2B, Bài đã đăng, Chi phí Marketing; mỗi ô có trạng thái Tốt / Gần đạt / Chậm / Thiếu số so với nhịp thời gian (đã qua 40% tháng thì kỳ vọng đạt 40% target).
- Câu hỏi: (1) Bên mình bảng này gồm những chỉ số nào? Ví dụ: GMV tổng tháng so với target, NMV, chi phí ads tổng, ROAS chung, doanh số B2B…? (2) "Bật/tắt" là mỗi người tự chọn ô nào hiện trên trang của mình, hay quản trị bật/tắt cho cả công ty? (3) Mọi nhân viên đều thấy bảng này, hay chỉ quản lý? (4) Bấm "xem chi tiết" thì sang dashboard brand/shop đang có là được chứ?
- Trả lời:

### OQ-017: Phần việc con, việc lặp lại, duyệt kết quả việc: bản đầu cần cái nào?
- Vùng: Công việc & dự án
- Người hỏi: dev — 2026-12-05
- Ngữ cảnh: Hệ thống tham khảo có: danh sách phần việc con (checklist) trong một việc; người phối hợp; việc lặp lại theo lịch (VD mỗi thứ Hai "chốt số tuần"); việc cần cấp trên duyệt kết quả mới tính xong; mẫu việc. F-15 có ghi "duyệt kết quả" nhưng vùng Công việc chưa có quy tắc nào cho phần này. Ghi chú của anh/chị nói công ty giao việc bằng miệng, xong là được.
- Câu hỏi: Bản đầu cần những cái nào trong: (a) checklist phần việc con, (b) người phối hợp, (c) việc lặp lại, (d) duyệt kết quả việc, (e) mẫu việc? Hay giữ đơn giản: giao việc, hạn, trạng thái là đủ?
- Trả lời:

### OQ-018: Đơn từ bản đầu gồm những loại nào? Nộp ở đâu khi vẫn dùng DingTalk?
- Vùng: Nhân sự
- Người hỏi: dev — 2026-12-05
- Ngữ cảnh: Tài liệu đang có 5 loại: nghỉ phép, đi muộn/về sớm, làm thêm, công tác, quên chấm công. Hệ thống tham khảo có thêm: tờ trình, mua văn phòng phẩm, xin nghỉ việc, cập nhật thông tin cá nhân, xin giấy xác nhận công tác; mỗi đơn có mã (VD NP-2611-001) và bản in. Ghi chú nói đơn từ "làm cơ bản luôn" nhưng "vẫn dùng DingTalk".
- Câu hỏi: (1) Bản đầu cần thêm loại đơn nào ngoài 5 loại trên? (2) Trong thời gian chưa kết nối DingTalk, nhân viên nộp đơn ở hệ thống mới hay vẫn nộp DingTalk? Nếu nộp cả hai nơi thì nơi nào là chính để tính bảng công?
- Trả lời:

### OQ-019: Người duyệt đã nghỉ việc hoặc không còn ai duyệt thì sao?
- Vùng: Duyệt dùng chung
- Người hỏi: dev — 2026-12-05
- Ngữ cảnh: Hệ thống tham khảo tự bỏ qua người duyệt đã nghỉ việc, và nếu một bước không còn ai duyệt thì chuyển lên Giám đốc. Tài liệu của mình mới có uỷ quyền khi vắng (QT-05).
- Câu hỏi: Ví dụ trưởng phòng Marketing nghỉ việc khi còn 5 đơn đang chờ anh ấy duyệt: (a) tự chuyển các đơn đó lên CEO; (b) chuyển cho trưởng phòng mới khi có; (c) trả đơn về người gửi để chọn lại người duyệt? Và người gửi có bao giờ được tự duyệt bước của chính mình không (ngoài quyền tự duyệt bài/ấn phẩm/ads)?
- Trả lời:

## Đã trả lời

### OQ-014: Số liệu bán B2B đang nằm ở đâu?
- Vùng: Dashboard & báo cáo (QT-21)
- Người hỏi: dev — 2026-12-04
- Ngữ cảnh: Báo cáo B2B cần doanh số bán sỉ cho chuỗi (Thế Giới Di Động, CellphoneS…) nhưng chưa biết lấy số từ đâu.
- Câu hỏi: Doanh số B2B hiện ghi ở đâu: file Excel, phần mềm Seven Seas (phiếu xuất cho chuỗi), MISA, hay chỗ khác? Ai đang giữ file đó?
- Trả lời (2026-12-04): File Excel của phòng B2B. Chỉ cần số liệu cơ bản: tên sản phẩm, SKU, số lượng bán, doanh số. Đã ghi vào `contexts/reporting/` QT-21.

### OQ-013: Tên chiến dịch quảng cáo đặt theo quy ước nào?
- Đã trả lời một phần (2026-12-04): đồng ý có quy ước; đang dùng `MẢNG_MỤCĐÍCH_SẢNPHẨM_YYMM`, tên quảng cáo = mã bài; kiểm tra cả quảng cáo Meta tự tạo; hướng tới tạo ads từ ERP. Còn hỏi: brand nằm ở đâu trong tên.
- Vùng: Quảng cáo (QT-02)
- Người hỏi: dev — 2026-12-04
- Ngữ cảnh: Tài khoản quảng cáo dùng chung nhiều brand thì hệ thống nhận brand qua tên chiến dịch.
- Câu hỏi: Dev đề xuất tên chiến dịch bắt đầu bằng mã brand và dấu gạch dưới, ví dụ `ANKER_Sale12.12`, `HAVIT_Tet`. Team ads dùng được quy ước này không? Hiện các tài khoản Facebook/Google có tách riêng theo brand không?
- Trả lời (2026-12-04): `BRAND_MẢNG_MỤCĐÍCH_SẢNPHẨM_YYMM` (VD `ANKER_B2C_MESS_TBGTR_2611`); tên quảng cáo = mã bài; tăng/tắt ngân sách do Trưởng phòng Marketing duyệt; tạo ads từ ERP để sau. Đã ghi vào `contexts/advertising/` QT-02.

### OQ-012: Ban Giám đốc có xem được mọi đơn duyệt không?
- Vùng: Duyệt (QT-08)
- Người hỏi: dev — 2026-12-04
- Ngữ cảnh: QT-08 ghi chỉ người gửi, người duyệt trong luồng và người được CC xem được đơn. Chưa rõ BGĐ.
- Câu hỏi: CEO có cần mở xem được mọi đơn (đơn nghỉ, bài viết, phiếu quà tặng…) kể cả khi không nằm trong luồng duyệt không?
- Trả lời (2026-12-04): Có, BGĐ xem được mọi đơn, kể cả đơn nghỉ phép. Đã ghi vào `contexts/approval/` QT-08.

### OQ-010: Có đưa phiếu lương vào hệ thống không?
- Vùng: Nhân sự, Tổ chức
- Người hỏi: dev — 2026-12-04
- Ngữ cảnh: Tổ chức QT-05 ghi nhân viên xem được lương của mình, Kế toán/Nhân sự/BGĐ xem lương mọi người. Vùng Nhân sự lại ghi lương vẫn tính ngoài hệ thống.
- Câu hỏi: Mỗi tháng Nhân sự có tải bảng lương (Excel) lên để từng người xem phiếu lương của mình không? Hay hệ thống không cần chứa lương?
- Trả lời (2026-12-04): Chưa đưa lương vào hệ thống ở bản đầu; khi hệ thống ổn mới thêm. Đã ghi vào `contexts/organization/` QT-05, `contexts/hr/`, `handoff.md`.

### OQ-009: Nhân sự có phải là một phòng riêng không?
- Vùng: Tổ chức
- Người hỏi: dev — 2026-12-04
- Ngữ cảnh: Rất nhiều quy tắc nhắc "phòng Nhân sự", nhưng danh sách 10 phòng ban trong `overview.md` không có Nhân sự.
- Câu hỏi: Nhân sự là phòng riêng có trưởng phòng, hay là vài người nằm trong phòng khác (ví dụ Kế toán)? (Thiết kế đang để là phòng riêng.)
- Trả lời (2026-12-04): Nhân sự là phòng riêng, hiện chỉ có 1 người. Đã ghi vào `overview.md`.

### OQ-011: Trưởng phòng có được chia quyền cho người phòng khác không?
- Vùng: Tổ chức (QT-10)
- Người hỏi: dev — 2026-12-04
- Ngữ cảnh: QT-10 ghi "cấp cao hơn có thể chia sẻ quyền, kể cả cho người khác phòng". Ví dụ trong QT-10 là Trưởng phòng Kho tích quyền "xem tồn kho" cho nhân viên Vận hành.
- Câu hỏi: (a) Trưởng phòng nào cũng chia quyền của phòng mình cho người phòng khác được; hay (b) chỉ Ban Giám đốc và Nhân sự mới chia chéo phòng? (Thiết kế đang để (b); ví dụ của QT-10 nghiêng về (a).)
- Trả lời (2026-12-04): (b) Chỉ Ban Giám đốc và Nhân sự chia quyền chéo phòng. Đã ghi vào `contexts/organization/` QT-10.

### OQ-008: Nhân viên có được hỏi trợ lý AI doanh số của brand mình không phụ trách không?
- Vùng: Trợ lý AI, Tổ chức
- Người hỏi: dev — 2026-12-04
- Ngữ cảnh: Vùng Tổ chức QT-04 ghi "ai cũng xem được báo cáo bán hàng của mọi brand". Vùng Trợ lý AI QT-05 lại có ví dụ "nhân viên chỉ phụ trách Anker hỏi doanh số brand khác thì trợ lý báo không có quyền xem". Hai chỗ đang ngược nhau.
- Câu hỏi: Nhân viên Vận hành phụ trách Anker mở dashboard có xem được doanh số Sharp không? Hỏi trợ lý AI thì sao? (Thiết kế đang cho xem được cả hai, theo QT-04.)
- Trả lời (2026-12-04): (b) Dashboard xem được doanh số mọi brand (Tổ chức QT-04); trợ lý AI chỉ trả lời về brand mình phụ trách. Đã ghi vào `contexts/ai-assistant/` QT-05 và `contexts/organization/` QT-04.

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

