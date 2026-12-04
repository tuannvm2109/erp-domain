# Quảng cáo

> Trạng thái: Nháp (đã đủ 11 bước, chuyên gia xác nhận tóm tắt 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Gom chi phí và chỉ số quảng cáo của mọi nền tảng (Shopee, TikTok, Google, Facebook) về một chỗ, để thấy GMV bán ra từ quảng cáo tương ứng với bao nhiêu chi phí quảng cáo. Số này ảnh hưởng lớn tới chiến lược. Tính năng: F-03, F-10, F-11, F-12, F-13, F-14, F-27.

Ai dùng (theo danh sách tính năng): Kế toán, Vận hành, Marketing, Ban Giám đốc.
- Ban Giám đốc: xem chi phí từng brand so với doanh số, và chi phí marketing từng kênh.
- Kế toán: dùng chi phí quảng cáo để tính lãi lỗ thực tế của công ty.

Hiện tại (theo lời chuyên gia):
- Shopee, TikTok: hệ thống (công cụ của chuyên gia) đã lấy được chỉ số quảng cáo.
- Google, Facebook: nhân viên tải file, điền vào Google Sheets, mất khoảng 2–3 tiếng mỗi tuần.

## 2. Thuật ngữ
Xem từ điển chung: ROAS, % GMV từ quảng cáo, GMV Max.

| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|

## 3. Đối tượng
Chưa có

## 4. Vòng đời / trạng thái
Chưa có

## 5. Quy tắc nghiệp vụ
### QT-01: Chi phí quảng cáo mọi nền tảng lấy tự động bằng công cụ riêng
- **Thì:** chi phí và chỉ số quảng cáo của Shopee, TikTok, Google, Facebook đều lấy tự động qua kết nối chính thức (API). Trước mắt, chuyên gia (Dev) làm một công cụ riêng chuyên kết nối API, lấy dữ liệu rồi đẩy vào kho dữ liệu của ERP. ERP không nhất thiết tự chứa tính năng lấy dữ liệu; ERP chỉ đọc (giống vùng Dữ liệu sàn).
- **Ví dụ (giả định):** sáng thứ Hai, thay vì nhân viên mất 2–3 tiếng tải file Facebook, Google rồi điền Google Sheets, công cụ đã tự đưa chi phí Facebook tuần trước của Anker (ví dụ 15 triệu) vào kho dữ liệu; dashboard hiện ngay.
- **Tần suất:** lấy theo giờ; khi lỗi xử lý như vùng Dữ liệu sàn (QT-02, QT-03) (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-02: Gắn chi phí quảng cáo Facebook vào brand
- **Thì:** biết một quảng cáo thuộc brand nào bằng một trong hai cách:
  - mỗi brand có fanpage và tài khoản quảng cáo riêng → mọi chi phí của tài khoản đó thuộc brand đó;
  - hoặc theo tên chiến dịch có tên brand.
- **Ví dụ (giả định):** tài khoản quảng cáo "Anker VN" chi 5 triệu tuần này → tính hết cho Anker. Một tài khoản chung chạy chiến dịch "ANKER_Sale12.12" chi 2 triệu → tính cho Anker.
- **Chưa rõ:** quy ước đặt tên chiến dịch cụ thể; chiến dịch không có tên brand thì vào mục "chưa gán brand", nhân viên Vận hành gán tay (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Quy ước đặt tên (OQ-013, 2026-12-04):** chuyên gia đồng ý có quy ước tên chiến dịch để hệ thống nhận brand. Phải kiểm tra cả quảng cáo tạo tự động trên Meta Ads (nhiều quảng cáo giờ do Meta tự tạo). Tạo quảng cáo từ ERP qua kết nối chính thức với Meta: để sau, nâng cấp sau (chuyên gia, 2026-12-04: cái gì liên quan tới kết nối bên thứ ba thì nâng cấp sau).
- **Thực tế đang dùng (ảnh chuyên gia gửi 2026-12-04, mục "Việc Ads hôm nay"):**
  - Tên chiến dịch: `MẢNG_MỤCĐÍCH_SẢNPHẨM_YYMM`, ví dụ `B2C_MESS_TBGTR_2611`.
  - **Chốt (2026-12-04):** thêm mã brand vào đầu tên chiến dịch: `BRAND_MẢNG_MỤCĐÍCH_SẢNPHẨM_YYMM`, ví dụ `ANKER_B2C_MESS_TBGTR_2611`. Hệ thống nhận brand từ phần đầu tên; tên sai quy tắc thì liệt kê ra và vào mục "chưa gán brand".
  - Tên quảng cáo = mã bài (chép ở trang Chạy Ads). Quảng cáo chưa gắn bài thì tiền chưa tính về content; đổi tên quảng cáo thành mã bài hoặc gắn tay ở Nhập số liệu → Ads Facebook.
  - Bài phải có trên web trước rồi mới chạy Ads; bài chưa có thì nhờ Content tạo trước.
  - Người viết đề xuất chạy Ads cho bài; người chạy Ads trả lời Nhận / Không nhận.
  - Hệ thống liệt kê quảng cáo đặt tên sai quy tắc, ví dụ "2210_TBG", "1811_PF_LAL_TBG TR_Lan".
  - Tăng, tắt ngân sách thì báo Trưởng phòng Marketing duyệt (chuyên gia xác nhận 2026-12-04). Vượt ngân sách đã duyệt vẫn đi luồng QT-04.

### QT-03: Cảnh báo ads theo giờ báo nhân viên phụ trách brand, CC quản lý
- **Khi:** theo dõi ads Shopee/TikTok theo giờ (F-13), một chỉ số vượt ngưỡng.
- **Thì:** báo cùng lúc cho cả nhân viên Vận hành của brand và người chạy ads bên Performance Marketing của brand đó; CC cấp quản lý. Ngưỡng cảnh báo tuỳ chỉnh được, không đặt mặc định cố định; chi tiết làm sau.
- **Ví dụ (giả định):** 15:00, chi phí ads Anker Shopee trong ngày vượt ngưỡng đã cài → cùng lúc báo nhân viên Vận hành phụ trách Anker và người chạy ads Anker bên Performance Marketing, CC Quản lý nhóm.
- **Ngưỡng và người nhận:** Dev và Trưởng phòng Vận hành sửa ngưỡng ads; "cấp quản lý" là Trưởng phòng Marketing; cảnh báo hiện trong hệ thống (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-04: Vượt ngân sách đã duyệt thì phải báo cáo và xin duyệt
- **Khi:** chi phí/ngân sách quảng cáo muốn vượt mốc ngân sách đã duyệt (F-14).
- **Thì:** chỉ cần vượt mốc đã duyệt là phải báo cáo và xin duyệt, lần lượt: người chạy ads gửi, chọn 1 người duyệt đầu (thường là Trưởng phòng Marketing) → Kế toán trưởng → CFO → CEO (giống vùng Duyệt QT-02). Có lưu lịch sử thay đổi; duyệt được ngay trên hệ thống (theo danh sách tính năng).
- **Ví dụ (giả định):** ngân sách ads tháng 12 của Anker đã duyệt 100 triệu. Ngày 15/12 người chạy ads muốn nâng lên 130 triệu (tăng 30%) → gửi yêu cầu; Trưởng phòng Marketing, Kế toán trưởng, CFO, CEO lần lượt duyệt. Nâng lên 101 triệu (vượt 1 triệu) cũng phải xin duyệt đủ luồng.
- **Lý do:** dòng tiền phải cực kỳ chặt chẽ vì hệ thống đang trong giai đoạn thử nghiệm.

### QT-05: Agent AI Facebook Ads tự tối ưu trong trần ngân sách
- **Thì:** Agent AI Facebook Ads (mua của bên thứ ba, F-11) được tự tắt quảng cáo kém và tự dồn tiền sang quảng cáo tốt, theo quy tắc cài sẵn. Tổng chi trong ngày không vượt trần ngân sách do Trưởng phòng Marketing đặt.
- **Ví dụ (chuyên gia xác nhận):** Agent tự tắt quảng cáo có ROAS dưới 5x, dồn tiền sang quảng cáo tốt; tổng chi trong ngày không vượt trần 10 triệu do Trưởng phòng Marketing đặt.
- **Trần nằm trong ngân sách đã duyệt:** tổng chi của Agent không được vượt ngân sách đã duyệt; muốn chi thêm phải xin duyệt theo QT-04.
- **Bật lại:** Agent không được tự bật lại quảng cáo đã tắt (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-06: Gợi ý loại/giữ video GMV Max: tự động hoặc duyệt tay
- **Thì:** gợi ý loại hoặc giữ video trong chiến dịch GMV Max của TikTok (F-03) có hai chế độ:
  - **Tự động:** Agent AI tự áp dụng gợi ý.
  - **Duyệt tay:** người chạy ads của brand xác nhận thì mới áp dụng.
- **Ví dụ (giả định):** hệ thống gợi ý "loại video A của Anker vì 3 ngày không ra đơn". Chế độ Tự động: video A bị loại ngay. Chế độ Duyệt tay: người chạy ads TikTok của Anker bấm đồng ý thì video A mới bị loại.
- **Ai bật/tắt chế độ Tự động:** nhân viên chạy ads của brand, vì GMV Max thuộc quyền của người đó.
- **Đặt theo:** brand (agent đề xuất, chuyên gia đồng ý 2026-12-04).

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Nhân viên chạy ads (Performance Marketing) | Chạy quảng cáo trong ngân sách đã duyệt; bật/tắt chế độ Tự động và duyệt tay gợi ý GMV Max (QT-06); gửi yêu cầu vượt ngân sách (QT-04) | Chi vượt ngân sách đã duyệt khi chưa được duyệt |
| Trưởng phòng Marketing | Đặt trần ngân sách cho Agent AI (QT-05); duyệt cấp 1 yêu cầu vượt ngân sách (QT-04) | |
| Kế toán trưởng, CFO, CEO | Duyệt lần lượt yêu cầu vượt ngân sách (QT-04) | |
| Kế toán | Dùng chi phí quảng cáo tính lãi lỗ thực tế | |
| Ban Giám đốc | Xem chi phí từng brand so với doanh số, chi phí từng kênh | |

## 7. Thông báo
| Khi nào | Báo ai | CC |
|---|---|---|
| Ads theo giờ vượt ngưỡng (QT-03) | Nhân viên Vận hành của brand và người chạy ads Performance Marketing (cùng lúc) | Cấp quản lý |

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Dữ liệu sàn (`marketplace-data`) | Chỉ số quảng cáo Shopee, TikTok lấy qua công cụ đồng bộ | Chi phí ads Anker Shopee 01/12: 7,4 triệu |
| Dashboard & báo cáo (`reporting`) | Cảnh báo R4, R5, R6, R10 dùng số liệu quảng cáo | Havit R6 |
| Duyệt dùng chung (`approval`) | F-14: thay đổi lớn về ngân sách phải duyệt | |
| Tài chính (`finance`) | Kế toán dùng chi phí quảng cáo tính lãi lỗ thực tế | |

## 9. Số liệu và báo cáo
- GMV từ quảng cáo so với chi phí quảng cáo (theo brand, theo kênh).
- Chi phí từng brand so với doanh số; chi phí marketing từng kênh (Ban Giám đốc xem).

## 10. Câu hỏi chưa trả lời
- [x] Google, Facebook: lấy tự động hay tải file? → Tự động qua API, bằng công cụ riêng (QT-01).
- [x] Kế toán dùng chi phí quảng cáo làm gì? → Tính lãi lỗ thực tế.
- [x] Chi phí Facebook gắn vào brand thế nào? → Tài khoản quảng cáo riêng của brand, hoặc tên chiến dịch (QT-02).
