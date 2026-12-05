# Danh sách tính năng & tiến độ phỏng vấn

## Tiến độ
- Giai đoạn hiện tại: **3. Làm rõ từng tính năng**
- Tính năng đang làm rõ: đã đi hết 16 vùng (tất cả Nháp). Câu hỏi mở OQ-001 đến OQ-006 đã trả lời; OQ-007 (máy chủ) chờ dev đề xuất. Mục 10 của các vùng đã xử lý xong (2026-12-04)
- Định hướng (chuyên gia, 2026-12-04): giai đoạn này chỉ cần đủ nghiệp vụ cơ bản để làm bản đầu, có thể mở rộng sau. Câu nào chuyên sâu (vd cảnh báo) thì agent đề xuất cách đơn giản, không đi sâu chi tiết.
- Đã xong mục 10: Nền tảng (trừ OQ-007 chờ dev), Tổ chức (trừ QT-06 thu chi để sau), Duyệt, Văn bản & ấn phẩm, Báo cáo, Kho, Marketing & nội dung, Nhân sự, Kết nối bên ngoài, KPI (các câu chuyên sâu theo gói đề xuất đơn giản, chuyên gia đồng ý 2026-12-04). Thu chi: gác lại cho team Kế toán (đã có trên MISA).
- 2026-12-04 (chiều): đã trả lời 6 câu hỏi của dev (luồng duyệt tiền, tình trạng đơn duyệt, vùng quyền, quy tắc làm cấu hình, Zalo bot, ERP tự tính cảnh báo).
- Dev gửi thêm OQ-008 đến OQ-014; đã trả lời OQ-008 đến OQ-014. Hết câu hỏi dev.
- Lần sau bắt đầu từ: trả lời câu hỏi mới của dev (nếu có); nhỏ: file Excel B2B đưa vào hệ thống bằng cách nào (Báo cáo QT-21); khi dev chạy kiểm tra cuối thì chuyên gia xác nhận để chuyển vùng sang Đã chốt.

Các giai đoạn: 1. Bức tranh tổng thể → 2. Danh sách tính năng → 3. Làm rõ từng tính năng

## Danh sách tính năng

Trạng thái: `Chưa làm` → `Đang làm` → `Nháp` → `Đã chốt`
Ưu tiên: `Phải có` / `Nên có` / `Để sau`

| # | Thứ tự làm rõ | Tính năng | Vùng | Ai dùng | Ưu tiên | Trạng thái |
|---|---|---|---|---|---|---|
| F-01 | 3 | Tự đồng bộ dữ liệu Shopee hằng ngày cho 8 brand: sản phẩm, đơn hàng, quảng cáo, Live, Video, Affiliate, hoàn/hủy, tiền về ví | Dữ liệu sàn (`marketplace-data`) | Tất cả phòng ban | Phải có | Nháp |
| F-02 | 3 | Đồng bộ dữ liệu TikTok Shop: tổng quan, quảng cáo GMV Max | Dữ liệu sàn (`marketplace-data`) | Tất cả phòng ban | Phải có | Nháp |
| F-03 | 5 | Gợi ý loại/giữ video trong chiến dịch GMV Max, có người xác nhận mới chạy | Quảng cáo (`advertising`) | Marketing, Vận hành, Video team | Nên có | Nháp |
| F-04 | 4 | Màn hình "Hiểu shop mỗi ngày": việc cần xử lý hôm nay của từng shop | Dashboard & báo cáo (`reporting`) | Tất cả phòng ban | Phải có | Nháp |
| F-05 | 4 | Gom tất cả brand vào một màn hình, so với target tháng | Dashboard & báo cáo (`reporting`) | Tất cả phòng ban | Phải có | Nháp |
| F-06 | 4 | Một dashboard cho mọi brand, mọi sàn | Dashboard & báo cáo (`reporting`) | Tất cả phòng ban | Phải có | Nháp |
| F-07 | 4 | So với hôm qua, cùng kỳ tháng trước và target, chỉ ra nguyên nhân tăng/giảm | Dashboard & báo cáo (`reporting`) | Tất cả phòng ban | Phải có | Nháp |
| F-08 | 4 | Cảnh báo sớm khi ROAS thấp, chi phí tăng, doanh thu tụt | Dashboard & báo cáo (`reporting`) | Vận hành, Marketing | Nên có | Nháp |
| F-09 | 4 | Mỗi sáng 08:30 tự gửi tóm tắt AI vào nhóm Zalo, mỗi brand một tin (bản đầu: chỉ hiện trên dashboard, gửi Zalo để sau) | Dashboard & báo cáo (`reporting`) | Tất cả phòng ban | Nên có | Nháp |
| F-10 | 5 | Tự tổng hợp chi phí ads tuần/tháng từ Shopee, TikTok, Google, Facebook, thay cho báo cáo làm tay | Quảng cáo (`advertising`) | Kế toán, Vận hành, Marketing, Ban Giám đốc | Phải có | Nháp |
| F-11 | 5 | Agent AI Facebook Ads (mua bên thứ 3): tự tối ưu theo quy tắc, có trần ngân sách | Quảng cáo (`advertising`) | Marketing, Vận hành | Nên có | Nháp |
| F-12 | 5 | Kéo chi phí Facebook Ads vào ERP, xem chi phí theo bài và theo brand | Quảng cáo (`advertising`) | Marketing, Vận hành | Nên có | Nháp |
| F-13 | 5 | Theo dõi ads Shopee/TikTok theo giờ, cảnh báo khi vượt ngưỡng | Quảng cáo (`advertising`) | Marketing, Vận hành | Nên có | Nháp |
| F-14 | 2 | Thay đổi lớn về ngân sách phải duyệt qua Zalo, có lưu lịch sử thay đổi. Chuyên gia bổ sung: có thể duyệt ngay trên hệ thống | Duyệt dùng chung (`approval`), Quảng cáo (`advertising`) | Marketing, Vận hành | Phải có | Nháp |
| F-15 | 7 | Giao việc, dự án, kanban, duyệt kết quả | Công việc & dự án (`tasks`) | Tất cả phòng ban | Phải có (chưa ưu tiên cao, chỉ cần nghiệp vụ cơ bản trước) | Nháp |
| F-16 | 8 | Marketing: viết, duyệt, đăng bài, order media, lịch quay | Marketing & nội dung (`marketing-content`) | Tất cả phòng ban | Phải có (chưa ưu tiên cao, chỉ cần nghiệp vụ cơ bản trước) | Nháp |
| F-17 | 9 | Số liệu và KPI theo tháng, mục tiêu năm/tháng | KPI & mục tiêu (`kpi`) | Tất cả phòng ban | Phải có (chưa ưu tiên cao, chỉ cần nghiệp vụ cơ bản trước) | Nháp |
| F-18 | 10 | Nhân sự: chấm công, đơn từ, tuyển dụng | Nhân sự & đào tạo (`hr`) | Tất cả phòng ban | Phải có (chưa ưu tiên cao, chỉ cần nghiệp vụ cơ bản trước) | Nháp |
| F-19 | 11 | Thu chi: ngân sách phòng ban, đề nghị thanh toán, tạm ứng | Thu chi (`finance`) | Tất cả phòng ban | Phải có (chưa ưu tiên cao, chỉ cần nghiệp vụ cơ bản trước) | Nháp |
| F-20 | 12 | Kho: phiếu nhập/xuất, đơn mua hàng, trả hàng | Kho (`warehouse`) | Tất cả phòng ban | Phải có (chưa ưu tiên cao, chỉ cần nghiệp vụ cơ bản trước) | Nháp (chi tiết bổ sung sau) |
| F-21 | 1 | Luồng duyệt nhiều cấp, phân quyền theo vai trò, thông báo realtime | Tổ chức & phân quyền (`organization`), Duyệt dùng chung (`approval`), Thông báo & trao đổi (`communication`) | Tất cả phòng ban | Phải có (chưa ưu tiên cao, chỉ cần nghiệp vụ cơ bản trước) | Chưa làm |
| F-22 | 14 | Trợ lý AI hỏi số liệu bằng lời thường, mỗi người chỉ thấy dữ liệu đúng quyền, có ghi log | Trợ lý AI (`ai-assistant`) | Tất cả phòng ban | Nên có (nâng cấp dần; chủ yếu cần kết nối được với Claude) | Nháp |
| F-23 | 14 | Chế độ Tư vấn: sau số liệu đưa 2-3 gợi ý hành động | Trợ lý AI (`ai-assistant`) | Tất cả phòng ban | Nên có (nâng cấp dần; chủ yếu cần kết nối được với Claude) | Nháp |
| F-24 | 14 | Chatbot nội bộ trả lời SOP, bảng giá, phí sàn, chính sách brand, có dẫn link nguồn | Trợ lý AI (`ai-assistant`) | Tất cả phòng ban | Nên có (nâng cấp dần; chủ yếu cần kết nối được với Claude) | Nháp |
| F-25 | 14 | AI soạn nháp báo cáo tháng, kế hoạch ngân sách, đối soát ví với đơn hàng để người duyệt | Trợ lý AI (`ai-assistant`) | Tất cả phòng ban | Nên có (nâng cấp dần; chủ yếu cần kết nối được với Claude) | Nháp |
| F-26 | 14 | Chatbot trực đêm trả lời khách trên Shopee/TikTok từ 22:00 đến 08:00, ca khó chuyển cho ca sáng | Trợ lý AI (`ai-assistant`) | Chưa có | Để sau | Chưa làm |
| F-27 | 5 | Tự động chỉnh ngân sách ads Shopee/TikTok | Quảng cáo (`advertising`) | Chưa có | Để sau | Chưa làm |
| F-28 | 15 | Chạy trên server riêng của Eroc, backup hằng ngày | Hạ tầng & bảo mật (`platform`) | Người được phỏng vấn phụ trách triển khai | Nên có | Nháp |
| F-29 | 15 | Tài khoản và mật khẩu shop chuyển vào kho mật khẩu, không để trong Google Sheet | Hạ tầng & bảo mật (`platform`) | Người được phỏng vấn phụ trách triển khai | Nên có | Nháp |
| F-30 | 15 | Chi phí AI có đặt trần hằng tháng | Hạ tầng & bảo mật (`platform`) | Người được phỏng vấn phụ trách triển khai; quản lý và Kế toán dùng | Nên có | Nháp |
| F-31 | 6 | Lưu link ấn phẩm truyền thông, video… theo từng loại tài liệu | Tài liệu & biểu mẫu (`documents`) | Chưa có | Phải có | Nháp |
| F-32 | 6 | Tạo nhanh văn bản lặp đi lặp lại theo biểu mẫu có sẵn | Tài liệu & biểu mẫu (`documents`) | Chưa có | Phải có | Nháp |
| F-33 | 11 | Kết nối phần mềm kế toán MISA | Thu chi (`finance`) | Chưa có | Để sau | Chưa làm |
| F-34 | 4 | Báo cáo tồn kho và báo cáo B2B | Dashboard & báo cáo (`reporting`) | B2B (cả phòng), Vận hành, Chuỗi cung ứng, Kế toán | Nên có | Nháp |
| F-35 | 16 | Kết nối với DingTalk, phần mềm kho của Seven Seas (7Smarine, bên cho công ty thuê kho), và nếu được thì Lark (của ByteDance), vì dữ liệu đang nằm nhiều nơi | Kết nối bên ngoài (`integrations`) | Chưa có | Để sau | Nháp |
| F-36 | 10 | Đào tạo: onboarding nhân viên mới, khoá học bắt buộc | Nhân sự & đào tạo (`hr`) | Chưa có | Để sau | Chưa làm |
| F-37 | 13 | Trao đổi nội bộ: bảng tin, nhắn tin trong hệ thống | Thông báo & trao đổi (`communication`) | Chưa có | Để sau | Nháp (bảng tin đơn giản; nhắn tin để sau) |
| F-38 | — | Trang "Việc của tôi": danh sách việc cần làm + bảng KPI chung cả công ty (bật/tắt từng chỉ số, nút xem chi tiết). Nguồn: ghi chú chuyên gia 2026-12-05 (`references/erp-smes.md`) | Dashboard & báo cáo (`reporting`), Công việc (`tasks`) | Tất cả nhân viên | Chưa có | Chưa làm (chờ OQ-016) |

## Vùng nghiệp vụ và thứ tự làm rõ

Chuyên gia duyệt ngày 2026-12-03. Cột "Thứ tự làm rõ" trong bảng trên là số thứ tự vùng. F-14 và F-21 thuộc nhiều vùng.

1. Tổ chức & phân quyền (`organization`)
2. Duyệt dùng chung (`approval`)
3. Dữ liệu sàn (`marketplace-data`)
4. Dashboard & báo cáo (`reporting`)
5. Quảng cáo (`advertising`)
6. Tài liệu & biểu mẫu (`documents`)
7. Công việc & dự án (`tasks`)
8. Marketing & nội dung (`marketing-content`)
9. KPI & mục tiêu (`kpi`)
10. Nhân sự & đào tạo (`hr`)
11. Thu chi (`finance`)
12. Kho (`warehouse`)
13. Thông báo & trao đổi (`communication`)
14. Trợ lý AI (`ai-assistant`)
15. Hạ tầng & bảo mật (`platform`)
16. Kết nối bên ngoài (`integrations`)

## Danh sách người dùng kể (Giai đoạn 2, bước 1)

Ghi nguyên ý chuyên gia kể ngày 2026-12-03, giữ cách chia nhóm của họ. Nhóm "Giai đoạn 2" là do chuyên gia tự xếp; chưa quy đổi sang mức ưu tiên.

**Dữ liệu sàn (Soi shop)**
- F-01. Tự đồng bộ dữ liệu Shopee hằng ngày cho 8 brand: sản phẩm, đơn hàng, quảng cáo, Live, Video, Affiliate, hoàn/hủy, tiền về ví
- F-02. Đồng bộ dữ liệu TikTok Shop: tổng quan, quảng cáo GMV Max
- F-03. Gợi ý loại/giữ video trong chiến dịch GMV Max, có người xác nhận mới chạy
- F-04. Màn hình "Hiểu shop mỗi ngày": việc cần xử lý hôm nay của từng shop
- F-05. Gom tất cả brand vào một màn hình, so với target tháng

**Dashboard và báo cáo**
- F-06. Một dashboard cho mọi brand, mọi sàn
- F-07. So với hôm qua, cùng kỳ tháng trước và target, chỉ ra nguyên nhân tăng/giảm
- F-08. Cảnh báo sớm khi ROAS thấp, chi phí tăng, doanh thu tụt
- F-09. Mỗi sáng 08:30 tự gửi tóm tắt AI vào nhóm Zalo, mỗi brand một tin
- F-10. Tự tổng hợp chi phí ads tuần/tháng từ Shopee, TikTok, Google, Facebook, thay cho báo cáo làm tay

**Quảng cáo**
- F-11. Agent AI Facebook Ads (mua bên thứ 3): tự tối ưu theo quy tắc, có trần ngân sách
- F-12. Kéo chi phí Facebook Ads vào ERP, xem chi phí theo bài và theo brand
- F-13. Theo dõi ads Shopee/TikTok theo giờ, cảnh báo khi vượt ngưỡng
- F-14. Thay đổi lớn về ngân sách phải duyệt qua Zalo, có lưu lịch sử thay đổi

**ERP vận hành (Nhịp vận hành)**
- F-15. Giao việc, dự án, kanban, duyệt kết quả
- F-16. Marketing: viết, duyệt, đăng bài, order media, lịch quay
- F-17. Số liệu và KPI theo tháng, mục tiêu năm/tháng
- F-18. Nhân sự: chấm công, đơn từ, tuyển dụng
- F-19. Thu chi: ngân sách phòng ban, đề nghị thanh toán, tạm ứng
- F-20. Kho: phiếu nhập/xuất, đơn mua hàng, trả hàng
- F-21. Luồng duyệt nhiều cấp, phân quyền theo vai trò, thông báo realtime

**AI**
- F-22. Trợ lý AI hỏi số liệu bằng lời thường, mỗi người chỉ thấy dữ liệu đúng quyền, có ghi log
- F-23. Chế độ Tư vấn: sau số liệu đưa 2-3 gợi ý hành động
- F-24. Chatbot nội bộ trả lời SOP, bảng giá, phí sàn, chính sách brand, có dẫn link nguồn
- F-25. AI soạn nháp báo cáo tháng, kế hoạch ngân sách, đối soát ví với đơn hàng để người duyệt

**Giai đoạn 2**
- F-26. Chatbot trực đêm trả lời khách trên Shopee/TikTok từ 22:00 đến 08:00, ca khó chuyển cho ca sáng
- F-27. Tự động chỉnh ngân sách ads Shopee/TikTok

**Hạ tầng và bảo mật**
- F-28. Chạy trên server riêng của Eroc, backup hằng ngày
- F-29. Tài khoản và mật khẩu shop chuyển vào kho mật khẩu, không để trong Google Sheet
- F-30. Chi phí AI có đặt trần hằng tháng

**Bổ sung (chuyên gia xác nhận cùng ngày)**
- F-31. Lưu link ấn phẩm truyền thông, video… theo từng loại tài liệu
- F-32. Tạo nhanh văn bản lặp đi lặp lại theo biểu mẫu có sẵn
- F-33. Kết nối phần mềm kế toán MISA
- F-34. Báo cáo tồn kho và báo cáo B2B
- F-35. Kết nối với DingTalk, phần mềm kho của Seven Seas (7Smarine, bên cho công ty thuê kho), và nếu được thì Lark (của ByteDance), vì dữ liệu đang nằm nhiều nơi

Chuyên gia nói thêm về F-35: DingTalk là nơi lưu trữ cuối cùng của mọi dữ liệu: file Excel báo cáo bán hàng tải từ các sàn, file ads đối soát, invoice từ Facebook. Hệ thống mới lấy dữ liệu từ DingTalk hay gửi dữ liệu lên DingTalk: xem OQ-004.

**Bổ sung khi gợi nhớ theo nhóm (chuyên gia xác nhận cần có, chưa nói chi tiết)**
- F-36. Đào tạo: onboarding nhân viên mới, khoá học bắt buộc
- F-37. Trao đổi nội bộ: bảng tin, nhắn tin trong hệ thống

## Nhật ký

| Ngày | Đã làm | Đang dở | Lần sau |
|---|---|---|---|
| 2026-12-03 → 2026-12-04 | Giai đoạn 1 (tổng quan), Giai đoạn 2 (37 tính năng, ưu tiên, 16 vùng). Giai đoạn 3: làm rõ và chuyên gia xác nhận tóm tắt 7 vùng: Tổ chức, Duyệt, Dữ liệu sàn, Dashboard & báo cáo, Quảng cáo, Tài liệu & biểu mẫu, Công việc & dự án | Câu hỏi mở: OQ-001, OQ-004, OQ-005, OQ-006 và mục 10 của từng vùng | Vùng 8 Marketing & nội dung (F-16) |
| 2026-12-04 | Làm vùng 8–16 (F-16, F-28–F-37); trả lời OQ-001–006; xử lý hết mục 10 các vùng (gói đề xuất đơn giản, chuyên gia đồng ý); Thu chi gác cho team Kế toán (MISA); review toàn bộ, chốt gói bổ sung sau review, công thức NMV bản 1; viết `handoff.md` bàn giao dev | OQ-007 chờ dev; các mục "để sau" và chưa rõ nhỏ trong `handoff.md` mục 5 | Trả lời câu hỏi của dev; xác nhận kiểm tra cuối để chuyển Đã chốt |
| 2026-12-04 (chiều) | Trả lời 6 câu hỏi của dev: duyệt tiền (người duyệt đầu do người gửi chọn → KTT → CFO → CEO), tình trạng đơn duyệt, vùng quyền, quy tắc đề xuất làm cấu hình, Zalo bot, ERP tự tính cảnh báo | Danh sách bảng kho dữ liệu chung (hai dev trao đổi) | Kiểm tra cuối để chuyển Đã chốt |
| 2026-12-04 (tối) | Trả lời OQ-008 đến OQ-014 của dev (trợ lý AI chỉ trả lời brand mình, chia quyền chéo phòng chỉ BGĐ/Nhân sự, Nhân sự 1 người, lương để sau, BGĐ xem mọi đơn, tên chiến dịch có mã brand, kết nối bên thứ ba để sau, B2B từ Excel) | File Excel B2B đưa vào thế nào | Câu hỏi mới của dev; kiểm tra cuối |
| 2026-12-05 | Dev đọc hệ thống tham khảo ERP-SMEs + ghi chú chuyên gia, ghi vào `references/erp-smes.md`; thêm F-38 và OQ-015 đến OQ-019 | OQ-015 đến OQ-019 | Chuyên gia trả lời OQ-015 đến OQ-019 qua `/interview` |
