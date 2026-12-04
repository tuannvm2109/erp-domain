# Từ điển thuật ngữ

Mỗi khái niệm chỉ có **một** tên trong code. Agent và dev phải dùng đúng cột "Tên trong code".

| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với | Vùng | Trạng thái |
|---|---|---|---|---|---|---|
| _(VD) Đơn nghỉ phép_ | _`LeaveRequest`_ | _Yêu cầu nghỉ làm có hưởng/không hưởng lương, cần quản lý duyệt_ | _Chị Lan xin nghỉ 2 ngày 10–11/12 để đi khám_ | _Đơn đề xuất (không liên quan ngày nghỉ)_ | _Đơn từ_ | _Nháp_ |
| Vùng quyền | `PermissionArea` | Nhóm các quyền theo một nhóm dữ liệu; quyền làm rộng theo vai trò, không quá chi tiết | Kho vận: xem tồn kho, nhập tồn kho (giả định) | Vai trò | Tổ chức | Nháp |
| Nhân viên | `Employee` | Người làm việc trong công ty, có tài khoản đăng nhập hệ thống | Chưa có | | Tổ chức | Nháp |
| Quản lý trực tiếp | `directManager` | Người quản lý ngay trên một nhân viên: trưởng bộ phận, hoặc Quản lý nhóm ở phòng Vận hành. Là người giao brand và thêm quyền | Chưa có | Trưởng bộ phận | Tổ chức | Nháp |
| Trưởng bộ phận | `DepartmentHead` | Người đứng đầu một phòng ban. Mỗi phòng có 1 trưởng bộ phận | Chưa có | Quản lý nhóm | Tổ chức | Nháp |
| Content | `Content` (phòng) | Phòng Nội dung, làm về viết bài. Thường gọi là Content | Chưa có | Video (phòng/nhóm làm video, có trưởng phòng Video riêng) | Tổ chức | Nháp |
| Trưởng phòng Video | `VideoHead` | Người đứng đầu phòng Video (phòng riêng), duyệt order media. Có thể do trưởng phòng Marketing kiêm | Chưa có | Trưởng phòng Content | Tổ chức, Duyệt | Nháp |
| Kế toán trưởng | `ChiefAccountant` | Người đứng đầu phòng Kế toán; duyệt các việc liên quan tới tiền cùng CFO và CEO | Chưa có | CFO | Tổ chức, Duyệt | Nháp |
| Quản lý nhóm | `TeamManager` | Cấp quản lý dưới trưởng bộ phận, hiện chỉ có ở phòng Vận hành | Chưa có | Trưởng bộ phận | Tổ chức | Nháp |
| Brand | `Brand` | Nhãn hiệu mà nhân viên Vận hành phụ trách bán. Mỗi nhân viên phụ trách 1–2 brand. Một brand thường có 1–3 shop trên các sàn, có thể nhiều shop trên cùng một sàn | Anker | Shop (gian hàng) | Vận hành | Nháp |
| B2B (phòng) | `BusinessDevelopment` | Phòng Phát triển kinh doanh: bán sỉ sản phẩm của các nhãn hàng công ty có sang chuỗi bán lẻ | Bán cho Thế Giới Di Động, CellphoneS | Nền tảng B2B của brand (chưa rõ có phải cùng một thứ) | Tổ chức | Nháp |
| Shop (gian hàng) | `Shop` | Gian hàng của một brand trên một sàn (Shopee, TikTok Shop, Lazada). Một brand có thể có nhiều shop, kể cả nhiều shop trên cùng một sàn | Anker có 2 shop trên Shopee: Anker 1, Anker 2 | Brand | Dữ liệu sàn | Nháp |
| Nền tảng | `SalesChannel` | Nơi một brand được bán: Shopee, Facebook, TikTok Shop, Lazada, B2B, Website bán lẻ. Mỗi brand có 1–3 nền tảng | Chưa có | Sàn thương mại điện tử | Vận hành | Nháp |
| Thống nhất dữ liệu | `DataReconciliation` | Bước Dev hoặc trưởng phòng thay số nhập tay (nhập từ file Excel khi đồng bộ lỗi) bằng số chuẩn trên dashboard | Chưa có | Đối soát ví (tiền về ví) | Dữ liệu sàn | Nháp |
| Lỗi đồng bộ | `SyncFailed` | Trạng thái khi lấy dữ liệu từ sàn đã thử lại 3 lần vẫn lỗi; cần người xử lý tay | Shop Anker Shopee bị đăng xuất, 09:00 vẫn lỗi | | Dữ liệu sàn | Nháp |

| GMV | `gmv` | Doanh số theo số liệu sàn; hiện báo cáo dùng làm "Revenue". Sau này đổi sang NMV | Tổng 8 brand Shopee ngày 01/12/2026: 2,12 tỷ | NMV | Dashboard & báo cáo | Nháp |
| NMV (tiền về ví) | `nmv` | Số tiền thực nhận trên mỗi đơn hàng (chính là "tiền về ví"): tiền về tài khoản công ty sau khi đã trừ mọi chi phí. Bị thay đổi khi khách trả hàng/hoàn tiền, nên chỉ có số cuối cùng khi đơn đã hoàn tất, ngừng điều chỉnh. Sẽ thay GMV khi lấy dữ liệu qua API | Chưa có | GMV | Dashboard & báo cáo | Nháp |
| MTD | `mtd` | Cộng dồn từ ngày 1 của tháng tới ngày báo cáo | Anker MTD tháng 12 (ngày 01/12): 268 triệu | | Dashboard & báo cáo | Nháp |
| ROAS | `roas` | Doanh số từ quảng cáo chia chi phí quảng cáo | Anker 01/12: 26,92x | | Dashboard & báo cáo | Nháp |
| % GMV từ quảng cáo | `gmvAdsShare` | Phần doanh số đến từ quảng cáo | Havit MTD 01/12: 98,70% | | Dashboard & báo cáo | Nháp |
| Mốc so sánh | `baseline` | Trung vị cùng thứ trong tuần của 4 tuần trước, bỏ ngày sale | Anker 01/12: 166 triệu | Cùng ngày tháng trước | Dashboard & báo cáo | Nháp |
| Ngày sale | `SaleDay` | Ngày đôi (1.1 … 12.12) cộng 1 ngày trước và 1 ngày sau | 10/11, 11/11, 12/11 | | Dashboard & báo cáo | Nháp |
| Cảnh báo | `Alert` | Báo một chỉ số của shop vượt ngưỡng (R1–R10, DATA); mức Đỏ/Vàng/Cần kiểm tra/Tham khảo | 20261201-ANKER-R3 | | Dashboard & báo cáo | Nháp |
| Sự cố | `Incident` | Loại cảnh báo theo ngày, có thể lên Đỏ, hạn 12:00 | R1 doanh số ngày giảm | Vấn đề cấu trúc | Dashboard & báo cáo | Nháp |
| Vấn đề cấu trúc | `Structural` | Loại cảnh báo theo xu hướng, tối đa Vàng, hạn thứ Hai tuần sau | R6 phụ thuộc quảng cáo | Sự cố | Dashboard & báo cáo | Nháp |
| Ngưỡng nhỏ | `materialityThreshold` | 10 triệu/ngày; shop dưới mức này chỉ có cảnh báo tham khảo | Liby 1,9 triệu/ngày | | Dashboard & báo cáo | Nháp |
| Thiệt hại ước tính/ngày | `estimatedImpactPerDay` | Tiền ước mất mỗi ngày do một vấn đề; dùng xếp thứ tự việc | Anker R3: 60,3 triệu/ngày | | Dashboard & báo cáo | Nháp |
| GMV Max | `gmvMax` | Hình thức quảng cáo của TikTok Shop, gồm cả quảng cáo sản phẩm (product ad) và quảng cáo video (video ad). Shopee không có quảng cáo video | Chưa có | Quảng cáo Shopee | Dữ liệu sàn, Dashboard & báo cáo | Nháp |
| Người phụ trách shop | `shopOwner` | Nhân viên Vận hành phụ trách brand/shop đó; người xử lý phần lớn cảnh báo | Chưa có | Người phụ trách kênh | Dashboard & báo cáo | Nháp |
| Trưởng Affiliate | `AffiliateHead` | Trưởng phòng Booking KOL/KOC (cùng một người; không có phòng Affiliate riêng), phụ trách kênh Affiliate; xử lý cảnh báo GMV Affiliate | Chưa có | Trưởng phòng Video, Trưởng phòng Live | Tổ chức, Dashboard & báo cáo | Nháp |
| Team Booking KOL/KOC | `KolBookingTeam` | Nhóm làm việc với KOL/KOC (người có ảnh hưởng) bán hàng qua Affiliate. Là phòng riêng | Chưa có | | Tổ chức | Nháp |
| Target tháng | `MonthlyTarget` | Mục tiêu doanh số của tháng, đặt cho cả brand và từng shop, có cả GMV và NMV. Chốt trong cuộc họp rồi Trưởng phòng Vận hành nhập vào hệ thống | Chưa có | Dự báo doanh số tháng | Dashboard & báo cáo | Nháp |
| Hiểu shop mỗi ngày | `ShopDailyView` | Trang riêng của từng shop: báo cáo hôm qua, dữ liệu hôm nay (nếu đồng bộ thời gian thực), cảnh báo, việc cần làm | Trang shop Anker Shopee | Dashboard chung mọi brand | Dashboard & báo cáo | Nháp |
| Trần ngân sách | `budgetCap` | Mức chi tối đa trong ngày mà Agent AI quảng cáo không được vượt, do Trưởng phòng Marketing đặt | 10 triệu/ngày (ví dụ) | Ngân sách đã duyệt | Quảng cáo | Nháp |
| Ngân sách đã duyệt | `approvedBudget` | Ngân sách quảng cáo đã qua luồng duyệt; vượt dù 1 triệu cũng phải xin duyệt lại | Anker tháng 12: 100 triệu (ví dụ) | Trần ngân sách | Quảng cáo | Nháp |
| Link ấn phẩm | `AssetLink` | Đường link tới ấn phẩm/video trên Google Drive công ty, kèm loại, brand, chiến dịch, ngày làm, người làm | Chưa có | File gốc trên Google Drive | Tài liệu & biểu mẫu | Nháp |
| Việc | `Task` | Một đầu việc giao cho một người, có hạn chót; trạng thái Cần làm, Đang làm, Xong, Tạm dừng, Huỷ, Đang trễ hạn | Làm banner Anker Sale 12.12 (ví dụ) | Việc đang chờ bạn | Công việc | Nháp |
| Dự án | `Project` | Nhóm nhiều việc của nhiều phòng cho cùng một mục tiêu, có tiến độ chung | Sale 12.12 Anker (ví dụ) | Việc | Công việc | Nháp |
| Brief (order media) | `Brief` | Yêu cầu làm ấn phẩm truyền thông mà một phòng gửi cho team Video, ghi đơn giản trong một đoạn chữ (brand, loại ấn phẩm, ý tưởng, mục đích, hạn cần). "Order media" là cùng một thứ | Chưa có | Việc (`Task`) | Marketing & nội dung | Nháp |
| Lịch quay | `ShootingSchedule` | Lịch team Video tự xếp để quay các brief đang làm; chi tiết làm sau | Chưa có | | Marketing & nội dung | Nháp |
| Tiêu chí KPI | `KpiCriterion` | Chỉ tiêu đặt sẵn để đo KPI nhân viên; không dùng thì để trống hoặc bằng 0 | Chưa có | Target tháng | KPI & mục tiêu | Nháp |
| Đơn từ | `HrRequest` | Giấy xin phép nhân viên gửi duyệt: nghỉ phép, đi muộn/về sớm, làm thêm giờ, công tác, quên chấm công | Chưa có | Brief, đề nghị thanh toán | Nhân sự | Nháp |
| Đề nghị thanh toán | `PaymentRequest` | Đơn xin công ty chi tiền, gửi sau khi đã thống nhất nội dung với cấp trên; duyệt quản lý → kế toán → CFO → CEO | Chưa có | Tạm ứng | Thu chi | Nháp |
| Tạm ứng | `AdvanceRequest` | Xin tiền trước rồi mới chi; chi xong nộp hoá đơn, trả tiền thừa hoặc xin thêm phần thiếu, kế toán xác nhận hoàn ứng | Chưa có | Đề nghị thanh toán | Thu chi | Nháp |
| Seven Seas (7C) | `SevenSeas` | Kho thuê ngoài, đồng thời cung cấp phần mềm quản lý kho công ty đang dùng; nguồn số tồn kho | Chưa có | | Kho | Nháp |
| Bảng tin | `Announcement` | Nơi Nhân sự đăng thông báo chung cho cả công ty | Chưa có | Thông báo | Thông báo & trao đổi | Nháp |
| Trợ lý AI | `AiAssistant` | Claude kết nối vào ERP, trả lời câu hỏi số liệu và tài liệu nội bộ theo quyền người hỏi | "Doanh số Anker trên Shopee hôm qua bao nhiêu?" | Chatbot trực đêm (trả lời khách ngoài) | ai-assistant | Nháp |
| Mức bảo mật | `ConfidentialityLevel` | Mức gắn cho tài liệu/số liệu: Chung, Phòng ban, Mật | Lợi nhuận là Mật | Chưa có | ai-assistant | Nháp |
| Nhật ký câu hỏi | `AiQueryLog` | Ghi ai hỏi trợ lý câu gì, lúc nào; chỉ Ban giám đốc xem | Nhân viên A hỏi 5 câu ngày 04/12 | Chưa có | ai-assistant | Nháp |
| AI chuyên nghiệp | `AiMode.professional` | Mức AI người dùng tự chọn cho câu hỏi/yêu cầu khó, trả lời kỹ hơn, tốn chi phí hơn; mặc định là mức Đơn giản (`AiMode.simple`) | Phân tích vì sao doanh số giảm 3 tháng liền | Chế độ Tư vấn (gợi ý hành động, không phải mức AI) | ai-assistant | Nháp |
| Ngân sách AI | `AiBudget` | Mức chi tối đa cho AI mỗi tháng, có báo ngưỡng; BGĐ có thể duyệt mở thêm. Trần hiện tại 10.000.000đ/tháng | Tháng 11.11 mở thêm 2.000.000đ (giả định) | Ngân sách phòng ban | platform | Nháp |
| Bản sao lưu | `Backup` | Bản chép toàn bộ dữ liệu hệ thống, tự tạo mỗi đêm, giữ 30 ngày | Bản sao lưu đêm 03/12 | Chưa có | platform | Nháp |
| Kho mật khẩu | `PasswordVault` | Nơi cất tài khoản, mật khẩu shop trên các sàn thay Google Sheet; xem theo phân quyền, ghi lại ai xem | Mật khẩu shop Shopee brand X | Chưa có | platform | Nháp |
| Việc đang chờ bạn | `PendingItems` | Danh sách trên màn hình tổng quan gom những thứ đang chờ một người xử lý: việc, bài viết, order, văn bản. Bốn loại vẫn khác nhau hoàn toàn, mỗi loại theo cách xử lý riêng; chỉ hiện chung cho tiện nhìn | Chị A thấy 2 việc, 1 bài viết chờ duyệt, 1 order (giả định) | Việc (`Task`) | Dashboard & báo cáo | Nháp |
| Tỷ lệ affiliate | `affiliateRate` | Tỷ lệ hoa hồng affiliate cài trên sàn cho sản phẩm; nhân viên Vận hành quyết định điều chỉnh | Chưa có | Trưởng Affiliate (không quyết định tỷ lệ) | Dashboard & báo cáo | Nháp |
| Ngân sách phòng ban | `DepartmentBudget` | Số tiền một phòng được chi trong một kỳ; hiện chưa đặt | Chưa có | Ngân sách đã duyệt (quảng cáo) | Thu chi | Nháp |

## Thuật ngữ cần chuyên gia định nghĩa

Phác từ giao diện tham khảo, chưa có định nghĩa:

- Chờ duyệt
- Nội dung / Bài viết / Bài đã đăng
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
- Mục tiêu (trên giao diện tham khảo) có phải là Target tháng không?
- Chiến dịch GMV Max (cách quản lý chiến dịch)
- Live, Video, Affiliate (trong dữ liệu Shopee)
- Đối soát ví
- Nhịp vận hành
- Chế độ Tư vấn
- SOP, chính sách brand, phí sàn
- Ngân sách phòng ban, đề nghị thanh toán, tạm ứng
- Phiếu quà tặng
- Plan marketing
- Xin chi phí (có khác đề nghị thanh toán, tạm ứng không?)
- Phiếu nhập/xuất, đơn mua hàng, trả hàng
