# Dashboard & báo cáo

> Trạng thái: Nháp (đã đủ 11 bước, chuyên gia xác nhận tóm tắt 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

Nguồn chính của vùng này: báo cáo mẫu "Shopee Daily Brief" ngày 01/12/2026 do chuyên gia cung cấp. Báo cáo này do công cụ của chuyên gia tạo ra (bản 2.6.1), dùng bộ ngưỡng cảnh báo có hiệu lực từ 05/10/2026. Nội dung dưới đây chép lại cách báo cáo đang làm. Chỗ nào báo cáo không nói rõ thì ghi "Chưa rõ".

## 1. Mục đích
Gom số liệu bán hàng của mọi brand, mọi shop vào một chỗ. Từ đó so sánh, tìm điểm bất thường, chỉ ra việc cần làm hôm nay và việc cần xem trong tuần. Tính năng: F-04, F-05, F-06, F-07, F-08, F-09, F-34.

Ai dùng: tất cả phòng ban (theo danh sách tính năng). Người phải xử lý cảnh báo: người phụ trách shop, đội Performance Marketing, người phụ trách kênh (QT-05).

Hiện tại: chuyên gia tự chạy công cụ, xuất báo cáo Shopee hằng ngày (bản mẫu tạo lúc 09:25 ngày 02/12 cho số liệu ngày 01/12).

Chuyên gia muốn hệ thống không chỉ hiện chỉ số cơ bản sàn đưa ra, mà phân tích để tìm insight (so với ngày trước, với trung vị, trung bình, top xu hướng) và dự báo doanh số (xem vùng Dữ liệu sàn, mục 9).

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| GMV | `gmv` | Doanh số theo số liệu sàn. Hiện báo cáo dùng GMV làm "Revenue" (doanh thu) | Tổng 8 brand ngày 01/12: 2,12 tỷ | NMV |
| NMV (tiền về ví) | `nmv` | Số tiền thực nhận trên mỗi đơn hàng (chính là "tiền về ví"): tiền về tài khoản công ty sau khi đã trừ mọi chi phí. Bị thay đổi khi khách trả hàng/hoàn tiền, nên chỉ có số cuối cùng khi đơn đã hoàn tất, ngừng điều chỉnh. Sẽ thay GMV khi lấy dữ liệu qua API | Chưa có | GMV |
| Người phụ trách shop | `shopOwner` | Nhân viên Vận hành phụ trách brand/shop đó | Chưa có | Người phụ trách kênh |
| GMV Max | `gmvMax` | Quảng cáo TikTok Shop gồm cả quảng cáo sản phẩm và quảng cáo video | Chưa có | Quảng cáo Shopee (không có video) |
| MTD (từ đầu tháng) | `mtd` | Cộng dồn từ ngày 1 của tháng tới ngày báo cáo | MTD tháng 12 ngày 01/12 của Anker: 268 triệu | |
| ROAS | `roas` | Doanh số từ quảng cáo chia chi phí quảng cáo | Anker 01/12: 26,92x | |
| Chi phí quảng cáo | `adsCost` | Tiền chạy quảng cáo trong kỳ | Anker 01/12: 7,4 triệu | |
| % GMV từ quảng cáo | `gmvAdsShare` | Phần doanh số đến từ quảng cáo | Havit MTD: 98,70% | |
| Tỉ lệ thêm vào giỏ | `addToCartRate` | Tỉ lệ khách thêm hàng vào giỏ | Anker 01/12: 19,38% | Tỉ lệ chuyển đổi |
| Mốc so sánh (baseline) | `baseline` | Trung vị cùng thứ trong tuần của 4 tuần trước, bỏ ngày sale (QT-02) | Anker 01/12: 166 triệu | Cùng ngày tháng trước |
| Ngày sale | `SaleDay` | Ngày đôi (1.1 … 12.12) và 1 ngày trước, 1 ngày sau | 10/11, 11/11, 12/11 | |
| Cảnh báo | `Alert` | Thông báo một chỉ số của shop vượt ngưỡng (QT-05) | Anker R3: doanh số MTD giảm 18,4% | |
| Sự cố | `Incident` (loại cảnh báo) | Cảnh báo theo ngày, có thể lên Đỏ, phải xử lý trước 12:00 | R1 doanh số ngày giảm | Vấn đề cấu trúc |
| Vấn đề cấu trúc | `Structural` (loại cảnh báo) | Cảnh báo theo xu hướng, tối đa Vàng, xem trong tuần | R6 phụ thuộc quảng cáo | Sự cố |
| Ngưỡng nhỏ | `materialityThreshold` | Shop bán dưới 10 triệu/ngày: cảnh báo chỉ để tham khảo, không tô màu | Liby, Eroc, jonr | |
| Thiệt hại ước tính/ngày | `estimatedImpactPerDay` | Số tiền ước mất mỗi ngày do vấn đề; dùng để xếp thứ tự việc cần làm | Anker R3: 60,3 triệu/ngày | |

## 3. Đối tượng
### Cảnh báo (`Alert`)
- **Là gì:** một dòng báo vấn đề của một shop, theo một quy tắc R1–R10 hoặc lỗi dữ liệu (DATA).
- **Thông tin cần lưu (theo báo cáo mẫu):**

  | Thông tin | Ý nghĩa | Ví dụ |
  |---|---|---|
  | Mã | Ngày + shop + quy tắc | 20261201-ANKER-R3 |
  | Shop | Shop bị cảnh báo | Anker |
  | Mức | Đỏ / Vàng / Cần kiểm tra / Tham khảo | Vàng |
  | Loại | Sự cố / Vấn đề cấu trúc | Vấn đề cấu trúc |
  | Vấn đề | Tên quy tắc và số liệu | Doanh số MTD 268 triệu so với 328 triệu (-18,4%) |
  | Việc nên làm | Gợi ý hành động | Lên kế hoạch kéo doanh số phần còn lại của tháng (chiến dịch, voucher) |
  | Người xử lý | Người phụ trách shop / Performance Marketing / người phụ trách kênh | Người phụ trách shop |
  | Hạn | 12:00 ngày báo cáo, hoặc thứ Hai tuần sau | Thứ Hai 07/12 |
  | Thiệt hại ước tính/ngày | QT-10 | 60,3 triệu |

- **Ai tạo / sửa / xem / xoá:** hệ thống tự tạo. Còn lại: Chưa có.

### Bộ ngưỡng cảnh báo
- **Là gì:** các ngưỡng Vàng/Đỏ của R1–R10. Sửa đè, có lưu lịch sử ai sửa (QT-16). Báo cáo mẫu ghi "bản ngưỡng hiệu lực từ 05/10/2026".
- **Ai được sửa ngưỡng:** chỉ Dev và Trưởng phòng Vận hành (QT-16).

## 4. Vòng đời / trạng thái
### Mức cảnh báo
- **Bình thường** (●)
- **Vàng** (△): cần theo dõi.
- **Đỏ** (⚠): xử lý trước 12:00.
- **Cần kiểm tra** (◈): số liệu đáng ngờ. Không tính là Đỏ. Lần tải dữ liệu sau, nếu số đã đúng, cảnh báo trở về mức thật của nó.
- **Thiếu dữ liệu** (○), **Lỗi dữ liệu** (◇).
- **Tham khảo** (Info): dưới ngưỡng nhỏ, hoặc dữ liệu cũ; không tô màu.

Chuyển mức: Vàng lặp 2 ngày liền thì lên Đỏ (QT-07). Trạng thái xử lý của cảnh báo (đã nhận, đã xử lý, xác nhận): có cần, nhưng làm ở giai đoạn sau (QT-17). Giai đoạn đầu chỉ hiện cảnh báo.

## 5. Quy tắc nghiệp vụ
### QT-00: ERP tự tính chỉ số và cảnh báo từ dữ liệu thô
- **Thì:** công cụ lấy dữ liệu chỉ lấy dữ liệu thô đẩy vào kho dữ liệu chung. Mọi chỉ số, cảnh báo R1–R10, so sánh đều do ERP tự tính, để giảm vai trò của công cụ lấy dữ liệu (chuyên gia chốt 2026-12-04, trả lời câu hỏi dev).
- **Ví dụ (giả định):** công cụ đẩy doanh số ngày 01/12 của shop Anker Shopee vào kho; ERP tự so với mốc 4 tuần, thấy giảm 25% thì tự tạo cảnh báo R1 Vàng.

### QT-01: Các kỳ so sánh trong bảng số liệu
- **Thì:**
  - Số ngày: so với cùng ngày tháng trước, và so với hôm qua (chuyên gia chốt thêm 2026-12-04).
  - MTD: so với cùng số ngày đầu của tháng trước.
  - 7 ngày gần nhất: so với cùng 7 ngày của tháng trước.
- **Ví dụ:** Anker ngày 01/12: 268 triệu, so với 01/11: 328 triệu, giảm 18,4%. Ví dụ (giả định) so với hôm qua: brand X ngày 04/12 bán 10 triệu, ngày 03/12 bán 12 triệu: giảm 17% so với hôm qua; ngày 04/11 bán 8 triệu: tăng 25% so với cùng ngày tháng trước. 7 ngày 25/11–01/12: 1,77 tỷ, so với 25/10–01/11: 1,79 tỷ, giảm 1,1%.

### QT-02: Mốc so sánh cho cảnh báo theo ngày
- **Thì:** cảnh báo theo ngày so với **trung vị** của cùng thứ trong tuần, 4 tuần trước, đã bỏ ngày sale. Dùng trung vị vì nó không bị một ngày đột biến kéo lệch.
- **Nếu:** sau khi bỏ ngày sale còn ít hơn 2 ngày, thì dùng cùng ngày tháng trước, và ghi chú trong ô cảnh báo.
- **Ví dụ:** ngày báo cáo thứ Ba 01/12. 4 thứ Ba trước là 10/11, 17/11, 24/11 và 03/11. Bỏ 10/11 vì sát 11.11. Trung vị 3 ngày còn lại của Anker là 166 triệu; doanh số 01/12 là 268 triệu, cao hơn 61,2%.

### QT-03: Ngày sale
- **Thì:** ngày đôi (1.1, 2.2 … 9.9, 10.10, 11.11, 12.12) và 1 ngày trước, 1 ngày sau là ngày sale. Ngày sale bị bỏ khỏi mốc so sánh.
- **Ngoại lệ:** trong 3 ngày sau ngày sale, ô cảnh báo ghi "Sau đợt sale, giảm có thể là bình thường", và R1, R2 mức Đỏ hạ xuống Vàng.
- **Ví dụ (giả định):** 13/12 doanh số Anker giảm 40% so với mốc → bình thường là Đỏ (R1), nhưng vì sát 12.12 nên chỉ Vàng.

### QT-04: Hai loại cảnh báo
- **Sự cố** (R1, R2, R4, R5, R7, R9, R10, DATA): có thể lên Đỏ, nằm trong "Việc cần làm hôm nay", hạn 12:00 ngày báo cáo.
- **Vấn đề cấu trúc** (R3, R6, R8): tín hiệu cộng dồn/xu hướng. Tối đa Vàng, không vào "Việc cần làm hôm nay", nằm ở "Xem trong tuần", hạn thứ Hai tuần sau.
- **Ví dụ:** báo cáo ngày 01/12 (thứ Ba): Anker R3, Havit R6, Tecno R6 đều nằm ở "Xem trong tuần", hạn thứ Hai 07/12. Không có cảnh báo Đỏ.

### QT-05: Mười quy tắc cảnh báo
| Mã | Quy tắc | Loại | Vàng | Đỏ | So với | Người xử lý |
|---|---|---|---|---|---|---|
| R1 | Doanh số ngày giảm | Sự cố | ≤ -20% | ≤ -35% | Mốc (QT-02) | Người phụ trách shop |
| R2 | Số đơn ngày giảm | Sự cố | ≤ -20% | ≤ -35% | Mốc (QT-02) | Người phụ trách shop |
| R3 | Doanh số MTD giảm | Cấu trúc | ≤ -10% | — | MTD tháng trước | Người phụ trách shop |
| R4 | Quảng cáo kém hiệu quả (chi phí tăng, ROAS giảm) | Sự cố | Chi phí ≥ +20% và ROAS ≤ -15% | Chi phí ≥ +40% và ROAS ≤ -25% | Mốc (QT-02) | Performance Marketing |
| R5 | ROAS dưới sàn | Sự cố | ROAS 3 ngày < sàn × 1,2 | ROAS 3 ngày < sàn | Sàn = ROAS 90 ngày × 70% (QT-08) | Performance Marketing |
| R6 | Phụ thuộc quảng cáo (% GMV từ quảng cáo, MTD) | Cấu trúc | ≥ 85% | — | Giá trị tuyệt đối | Performance Marketing |
| R7 | Chuyển đổi giảm (khách vào tăng, đơn giảm) | Sự cố | Khách vào ≥ +10% và đơn ≤ -15% | Khách vào ≥ +10% và đơn ≤ -30% | Mốc (QT-02) | Người phụ trách shop |
| R8 | GMV MTD của một kênh giảm | Cấu trúc | ≤ -30% | — | MTD tháng trước (kênh ≥ 20 triệu) | Người phụ trách kênh (QT-15) |
| R9 | Tỉ lệ thêm vào giỏ giảm | Sự cố | ≤ -20% | ≤ -35% | Mốc (QT-02) | Người phụ trách shop |
| R10 | Quảng cáo bị dừng | Sự cố | — | Chi phí = 0 trong khi trung vị 4 tuần ≥ 500 nghìn | Mốc (QT-02) | Performance Marketing |

- **Ví dụ:**
  - Anker R3: doanh số MTD 268 triệu so với 328 triệu, giảm 18,4% (≤ -10%) → Vàng.
  - Havit R6: % GMV từ quảng cáo MTD 98,70% (≥ 85%) → Vàng.
  - Tecno R6: 86,01% (≥ 85%) → Vàng.
- **Gộp:** R1 và R2 cùng xảy ra thì gộp thành "Doanh số và số đơn giảm", lấy mức cao hơn; nhật ký vẫn giữ cả hai mã. Mỗi shop một thẻ cảnh báo, liệt kê mọi lý do.
- **Ghi chú:** ô cảnh báo R6 ghi "ngưỡng 85% / 92%". Chuyên gia: các ngưỡng này tuỳ chỉnh được (QT-16), không cần đi sâu.

### QT-06: Shop nhỏ chỉ để tham khảo
- **Khi:** shop bán dưới 10 triệu/ngày (ngưỡng nhỏ).
- **Thì:** cảnh báo của shop chỉ là "Tham khảo", không tô màu.
  - Quy tắc theo ngày: tính bằng doanh số trung bình cùng thứ.
  - R3: tính bằng trung bình/ngày của MTD tháng trước.
  - R6: tính bằng trung bình/ngày của MTD tháng này.
- **Ví dụ:** Liby ngày 01/12 bán 1,9 triệu. R3 giảm 40,4% và R6 tăng 15% nhưng chỉ ghi "Tham khảo", không có cảnh báo màu.

### QT-07: Vàng lặp 2 ngày liền thì lên Đỏ
- **Thì:** cảnh báo Vàng loại Sự cố lặp lại 2 ngày liền thì lên Đỏ. R5 không áp dụng.
- **Ví dụ (giả định):** Havit ngày 01/12 R1 giảm 25% (Vàng), ngày 02/12 R1 giảm 22% (Vàng) → ngày 02/12 thành Đỏ, phải xử lý trước 12:00.

### QT-08: ROAS dưới sàn (R5)
- **Thì:** ROAS 3 ngày gần nhất = tổng GMV từ quảng cáo / tổng chi phí quảng cáo 3 ngày. Sàn = ROAS của 90 ngày trước × 70%. Dưới sàn: Đỏ. Từ sàn tới sàn × 1,2: tối đa Vàng. R5 không bao giờ tự lên Đỏ theo QT-07.
- **Ví dụ (giả định):** ROAS 90 ngày của shop X là 20x → sàn = 14x. ROAS 3 ngày là 15x (< 14 × 1,2 = 16,8x) → Vàng. Nếu 13x (< 14x) → Đỏ.

### QT-09: Quảng cáo bị dừng (R10)
- **Thì:** chi phí quảng cáo trong ngày = 0, trong khi trung bình cùng thứ ≥ 500 nghìn/ngày, và không có lỗi dữ liệu "có GMV quảng cáo nhưng chi phí = 0".
- **Ví dụ (giả định):** shop X thường chi khoảng 2 triệu/ngày quảng cáo; hôm nay chi 0 → Đỏ, Performance Marketing kiểm tra.

### QT-10: Thiệt hại ước tính/ngày, dùng để xếp thứ tự việc
- **Thì:** danh sách việc xếp theo thiệt hại ước tính/ngày. Mỗi shop một dòng (cảnh báo Đỏ có thiệt hại lớn nhất). Cách tính:
  - R1: doanh số trung bình 4 tuần − doanh số ngày.
  - R2, R7: (số đơn trung bình 4 tuần − số đơn) × giá trị đơn trung bình 4 tuần.
  - R3, R8: (MTD tháng trước − MTD hiện tại) / số ngày MTD.
  - R4: chi phí quảng cáo trung bình 4 tuần × (ROAS trung bình 4 tuần − ROAS ngày).
  - R5: chi phí quảng cáo trung bình 4 tuần × (sàn − ROAS 3 ngày).
  - R6: doanh số/ngày MTD × (% GMV từ quảng cáo − ngưỡng Vàng).
  - R9: (tỉ lệ thêm giỏ TB 4 tuần − tỉ lệ ngày) × khách vào TB 4 tuần × (đơn / khách thêm giỏ TB 4 tuần) × giá trị đơn TB 4 tuần.
  - R10: GMV quảng cáo trung bình 4 tuần.
- **Ví dụ:** Anker R3 ngày 01/12: (328 − 268) triệu / 1 ngày ≈ 60,3 triệu/ngày. Havit R6: 38,7 triệu × (98,70% − 85%) ≈ 5,3 triệu/ngày. Anker chiếm 88% tổng thiệt hại ước tính.

### QT-11: Kiểm tra chất lượng dữ liệu trước khi cảnh báo
- **Thì:** trước khi cảnh báo, kiểm tra dữ liệu từng shop:
  - **Thiếu dữ liệu ngày:**
    - INCOMPLETE (đồng bộ thiếu): có đơn nhưng người mua, số sản phẩm hoặc khách thêm giỏ = 0; có doanh số nhưng khách vào = 0; có chi phí quảng cáo nhưng GMV quảng cáo = 0 trong khi hôm trước > 0. Cảnh báo Đỏ theo ngày chuyển thành "Cần kiểm tra".
    - STALE (dữ liệu cũ): ngày dữ liệu mới nhất trước ngày báo cáo. Mọi cảnh báo theo ngày hạ xuống "Tham khảo".
  - **Bất thường cần kiểm tra:**
    - Có GMV quảng cáo nhưng chi phí = 0.
    - % GMV quảng cáo, tỉ lệ thêm giỏ hoặc ROAS giống hệt nhau (2 chữ số thập phân) ≥ 5/7 ngày.
    - Một kênh = 0 suốt 7 ngày trong khi MTD tháng trước ≥ 20 triệu.
    - Khách vào một ngày > 5 lần trung vị 28 ngày.

    Cảnh báo trên chỉ số liên quan thành "Cần kiểm tra"; shop vẫn tính là hợp lệ.
  - **Không có dữ liệu (NO_DATA):** mọi chỉ số = 0 ở ngày báo cáo và 7 ngày trước → không có trang riêng, không cảnh báo (shop không bán là bình thường).
  - Shop INCOMPLETE, STALE, có bất thường: thêm một cảnh báo DATA (loại Sự cố), hạn 12:00. Mọi số liệu đáng ngờ đưa hết lên dashboard chung, không gửi riêng cho ai (chuyên gia chốt).
- **Ví dụ:** báo cáo 01/12: "Shop hợp lệ 8/8"; "Không có dữ liệu: 1hora, QCY, TCL, dahua".
- **Liên quan:** vùng Dữ liệu sàn, QT-02, QT-03 (lỗi đồng bộ).

### QT-12: Doanh số "vì sao thay đổi"
- **Thì:** tách chênh lệch giữa mốc và hôm nay thành 3 phần: lượng khách vào (traffic), tỉ lệ chuyển đổi, giá trị đơn. Chỉ ra phần chính.
- **Ví dụ:** Anker 01/12: mốc 166 triệu; khách vào +34,6 triệu, chuyển đổi +80,9 triệu, giá trị đơn −13,8 triệu → 268 triệu. Phần chính: chuyển đổi.
- **Công thức tách:** dev đề xuất (chuyên gia, 2026-12-04).

### QT-13: Hiện dùng GMV, sau chuyển sang NMV
- **Thì:** hiện các chỉ số doanh số dùng GMV, vì công cụ lấy dữ liệu hiện chỉ lấy được GMV. Sau này, khi lấy qua kết nối chính thức (API), đổi công thức để mọi chỉ số tính theo NMV.
- **NMV là:** số tiền thực nhận trên mỗi đơn, tức tiền về tài khoản công ty sau khi trừ mọi chi phí.
- **Ví dụ (giả định):** đơn Anker GMV 1.000.000đ, sàn trừ các khoản phí và voucher tổng 180.000đ, công ty nhận về 820.000đ → NMV của đơn là 820.000đ.
- **NMV chính là "tiền về ví".**
- **Số cuối cùng và số gần đúng:** NMV bị thay đổi khi khách trả hàng/hoàn tiền, nên chỉ có số cuối cùng khi đơn đã hoàn tất, ngừng điều chỉnh. Trong lúc chờ, dùng một cách tính NMV gần đúng để phân tích là được.
- **Ví dụ (giả định, tiếp):** đơn trên được giao ngày 01/12, NMV gần đúng 820.000đ. Ngày 05/12 khách trả hàng, hoàn tiền → NMV cuối cùng của đơn là 0đ. Báo cáo ngày 02/12 dùng 820.000đ; báo cáo sau ngày 05/12 cập nhật lại.
- **Bản 1 cho dev (chuyên gia, 2026-12-04):** NMV là một cột tính riêng theo công thức. Công thức cơ bản: NMV = GMV − giá trị đơn hoàn/huỷ (trừ thêm phí sàn, voucher nếu dữ liệu có). Dev làm theo bản 1 trước; công ty chưa đồng ý thì điều chỉnh công thức trong quá trình dùng, nên công thức cần sửa được.
- **Ví dụ (giả định):** ngày 01/12 Anker GMV 100 triệu, đơn hoàn/huỷ 8 triệu → NMV bản 1 = 92 triệu.
- **Chưa rõ:** có trừ chi phí quảng cáo không; sau bao lâu thì đơn coi là ngừng điều chỉnh.

### QT-14: Chỉ số chung cho mọi sàn và chỉ số riêng từng sàn
- **Thì:** TikTok Shop có chỉ số tương đồng Shopee nên áp dụng chung bộ quy tắc cảnh báo. Nhưng hoạt động quảng cáo hai sàn khác nhau, nên tách:
  - **Chỉ số chung** (mọi sàn): NMV, GMV, đơn hàng, tổng chi phí đầu tư quảng cáo trên toàn kênh.
  - **Chỉ số chuyên sâu riêng từng sàn:** quảng cáo, affiliate, v.v.
- **Ví dụ:** Shopee không có quảng cáo video, nên không có chỉ số video ad. TikTok có GMV Max gồm cả quảng cáo sản phẩm và quảng cáo video, nên chỉ số quảng cáo TikTok tách riêng.
- **Ghi chú:** hiện công cụ chưa lấy dữ liệu TikTok (đã từng lấy). Bộ chỉ số và ngưỡng hiện tại do chuyên gia dùng Claude phân tích dữ liệu để xây.
- **Chưa rõ:** danh sách đầy đủ chỉ số riêng của mỗi sàn (dev đề xuất); ngưỡng cảnh báo cho TikTok có giống Shopee không.

### QT-15: Cảnh báo theo kênh gửi trưởng phòng của kênh, CC nhân viên Vận hành
- **Khi:** cảnh báo về GMV của kênh Live, Video hoặc Affiliate (ví dụ R8).
- **Thì:** người xử lý là trưởng phòng phụ trách kênh đó; CC nhân viên Vận hành phụ trách shop đó.
  - Live → Trưởng phòng Live (phòng Phát trực tiếp).
  - Video → Trưởng phòng Video.
  - Affiliate → Trưởng Affiliate (thuộc team Booking KOL/KOC).
  - Các kênh, yếu tố khác (ví dụ giỏ hàng sản phẩm) → nhân viên Vận hành của shop.
- **Ví dụ (giả định):** GMV Live MTD của shop Sharp giảm 35% so với tháng trước (≤ -30%) → cảnh báo Vàng R8 gửi Trưởng phòng Live, CC nhân viên Vận hành phụ trách Sharp.
- Team Booking KOL/KOC là phòng riêng; Trưởng Affiliate chính là trưởng phòng Booking KOL/KOC. Không có phòng Affiliate riêng. Việc điều chỉnh tỷ lệ affiliate trên sàn do nhân viên Vận hành quyết định (2026-12-04).

### QT-16: Chỉ Dev và Trưởng phòng Vận hành được sửa ngưỡng cảnh báo
- **Thì:** chỉ Dev và Trưởng phòng Vận hành được đổi các ngưỡng Vàng/Đỏ của R1–R10. Sửa đè lên mức cũ, không làm nhiều phiên bản; hệ thống ghi lại ai sửa, lúc nào, từ mức nào sang mức nào (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** Trưởng phòng Vận hành đổi ngưỡng Vàng của R1 từ -20% thành -15%, hiệu lực từ 10/12/2026. Trưởng phòng Marketing không đổi được. Lịch sử ghi: "Trưởng phòng Vận hành, R1 Vàng -20% → -15%, 10/12/2026".

### QT-17: Giai đoạn đầu chỉ hiện cảnh báo, chưa theo dõi xử lý
- **Thì:** giai đoạn đầu hệ thống chỉ hiện cảnh báo. Các bước nhận, xử lý, xác nhận đã xử lý, quá hạn báo ai: để giai đoạn sau (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ:** ngày 01/12 Anker có cảnh báo Vàng R3. Giai đoạn đầu: nhân viên Vận hành thấy cảnh báo trên dashboard, không phải bấm gì. Giai đoạn sau: nhân viên bấm "đã nhận", làm xong ghi lại việc đã làm.

### QT-18: Dự báo doanh số tháng: cách đơn giản trước
- **Thì:** giai đoạn đầu dự báo doanh số cả tháng bằng 1–2 cách đơn giản, có cơ sở khoa học. Ví dụ:
  - tăng tuyến tính: kéo dài xu hướng các ngày đã qua tới hết tháng;
  - trung bình: doanh số trung bình/ngày đã qua nhân số ngày của tháng.
- **Ví dụ (giả định):** ngày 10/12 shop X có MTD 300 triệu. Theo cách trung bình: 300 / 10 × 31 = 930 triệu cho cả tháng 12.
- **Sau này:** cắm trợ lý AI vào kho dữ liệu của ERP để phân tích, dự báo nâng cao. Vì vậy cần tính năng cơ bản làm khoa học, dữ liệu gọn gàng trước.
- **Số chính:** cách trung bình (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-19: Target tháng do Trưởng phòng Vận hành nhập
- **Thì:** target tháng được chốt trong cuộc họp bên ngoài hệ thống, sau đó Trưởng phòng Vận hành nhập vào hệ thống. Dashboard so doanh số với target (F-05).
- **Ví dụ (giả định):** cuối tháng 11 họp chốt target tháng 12 của Anker là 8 tỷ. Trưởng phòng Vận hành nhập 8 tỷ. Ngày 10/12 MTD Anker 2,4 tỷ → dashboard hiện đạt 30% target.
- **Đặt theo:** cả brand và từng shop; mỗi target có cả GMV và NMV.
- **Ví dụ (giả định, tiếp):** target tháng 12: Anker 8 tỷ GMV / 6,5 tỷ NMV; shop Anker Shopee 6 tỷ GMV / 4,9 tỷ NMV; shop Anker TikTok 2 tỷ GMV / 1,6 tỷ NMV.
- **Target brand và target shop:** không bắt buộc target brand bằng tổng target các shop; hệ thống hiện phần chênh lệch để tham khảo (agent đề xuất, chuyên gia đồng ý 2026-12-04). Ví dụ (giả định): Anker 8 tỷ, tổng 2 shop 7,5 tỷ → hiện "chênh 0,5 tỷ".
- **Nhập/sửa target:** Trưởng phòng Vận hành và Ban Giám đốc (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-20: "Hiểu shop mỗi ngày" là trang riêng từng shop
- **Thì:** màn hình "Hiểu shop mỗi ngày" (F-04) là trang riêng của từng shop, như trang shop trong báo cáo mẫu (cảnh báo, bảng chỉ số, vì sao doanh số thay đổi, việc cần làm). Trang xem được:
  - báo cáo hôm qua (từ lần đồng bộ 07:30);
  - dữ liệu cả hôm nay, nếu có đồng bộ thời gian thực từ công cụ khác.
- **Ví dụ:** 14:00 ngày 02/12, nhân viên Vận hành mở trang shop Anker Shopee: thấy báo cáo trọn ngày 01/12 (cảnh báo Vàng R3), và số đơn, doanh số từ 00:00 tới gần 14:00 ngày 02/12 nếu công cụ đồng bộ thời gian thực đã chạy.
- **Số liệu hôm nay chưa trọn ngày:** không chạy cảnh báo (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-21: Báo cáo tồn kho và báo cáo B2B (F-34)
- **Ai xem báo cáo tồn kho:** các trưởng phòng, Ban Giám đốc trở lên, và nhân viên Kho.
- **Nguồn số tồn kho:** phần mềm kho Seven Seas (7Smarine).
- **Báo cáo B2B:** giống các báo cáo cơ bản của bán lẻ (B2C): doanh số, tồn kho… Người xem chủ yếu: phòng B2B và các trưởng phòng.
- **Ví dụ (giả định):** nhân viên Kho, Trưởng phòng Vận hành và CEO xem được tồn kho của Anker; nhân viên Vận hành (không phải trưởng phòng) không xem được. Báo cáo B2B tháng 12 hiện doanh số bán sỉ Anker và tồn kho dành cho B2B.
- **Nguồn số liệu B2B:** file Excel của phòng B2B (chuyên gia, 2026-12-04, OQ-014).
- **Số liệu báo cáo B2B:** chỉ cần cơ bản: tên sản phẩm, SKU, số lượng bán, doanh số bán ra (chuyên gia, 2026-12-04). Ví dụ (giả định): tháng 12, Anker sạc dự phòng 10000mAh, SKU A1263, bán cho Thế Giới Di Động 500 cái, doanh số 250.000.000đ.
- **Chưa rõ:** file Excel B2B đưa vào hệ thống bằng cách nào (tải lên hay nhập tay). Ban Giám đốc xem được báo cáo B2B (agent đề xuất, chuyên gia đồng ý 2026-12-04).

## 6. Vai trò và quyền
Ai cũng xem được báo cáo bán hàng của mọi brand (vùng Tổ chức, QT-04). Người xử lý cảnh báo: xem QT-05, QT-15. Sửa ngưỡng cảnh báo: Dev và Trưởng phòng Vận hành (QT-16). Nhập target tháng: Trưởng phòng Vận hành (QT-19). Xem báo cáo tồn kho: trưởng phòng, Ban Giám đốc, nhân viên Kho. Xem báo cáo B2B: phòng B2B và các trưởng phòng (QT-21). Còn lại: Chưa có.

## 7. Thông báo
- Lỗi đồng bộ hiện trên dashboard hằng ngày (vùng Dữ liệu sàn, mục 7).
- F-09: mỗi sáng 08:30 tự gửi tóm tắt AI vào nhóm Zalo, mỗi brand một tin. Chuyên gia: tóm tắt làm đơn giản thôi, vì mọi người tự mở dashboard xem được chi tiết. Cách gửi: qua Zalo bot (có API Zalo bot, n8n có sẵn node Zalo): hệ thống soạn tin vắn tắt rồi gửi (chuyên gia chốt 2026-12-04, trả lời câu hỏi dev). **Bản đầu:** chưa gửi Zalo, chỉ hiện tóm tắt trên dashboard; gửi Zalo nâng cấp sau (chuyên gia, 2026-12-04: kết nối bên thứ ba để sau).
- Cảnh báo Đỏ/Vàng báo cho người xử lý qua đâu: Chưa có.

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Dữ liệu sàn (`marketplace-data`) | Nguồn số liệu; lỗi đồng bộ làm cảnh báo thành "Cần kiểm tra"/"Tham khảo" | Shop STALE → cảnh báo ngày chỉ "Tham khảo" |
| Quảng cáo (`advertising`) | R4, R5, R6, R10 dùng số liệu quảng cáo | Havit R6 |
| KPI (`kpi`) | Chưa có | |
| Kho (`warehouse`), Kết nối bên ngoài (`integrations`) | Số tồn kho lấy từ phần mềm kho Seven Seas (7Smarine) | Báo cáo tồn kho Anker |
| Trợ lý AI (`ai-assistant`) | Tóm tắt AI mỗi sáng (F-09), gợi ý việc nên làm | |

## 9. Số liệu và báo cáo
Báo cáo mẫu "Shopee Daily Brief" gồm các trang:

1. **Tổng quan mọi brand:**
   - Doanh số ngày, 7 ngày gần nhất, MTD (mỗi số so với tháng trước).
   - Dự báo doanh số cả tháng (ngày 01/12: 53,53 tỷ, tăng 11,3% so với tháng trước).
   - Số đơn, khách vào, tỉ lệ chuyển đổi, giá trị đơn trung bình, ROAS, chi phí quảng cáo/doanh số.
   - Tỉ trọng GMV theo kênh: giỏ hàng sản phẩm, Live của shop, Video của shop, Affiliate, khác/tự nhiên.
2. **Tóm tắt điều hành:**
   - Doanh số, số đơn, ROAS, chi phí quảng cáo: ngày và MTD, kèm so với trung vị cùng thứ.
   - Đếm cảnh báo (Đỏ, Vàng, Cần kiểm tra, Xem trong tuần, Dữ liệu).
   - "Việc cần làm hôm nay" và "Xem trong tuần".
   - Bảng shop × chỉ số (doanh số, số đơn, ROAS, chi phí quảng cáo, % GMV quảng cáo, tỉ lệ thêm giỏ) kèm nhận xét.
3. **Biểu đồ chẩn đoán:**
   - Doanh số 28 ngày so với mốc.
   - Doanh số hôm nay của từng shop so với mốc.
   - Chi phí quảng cáo so với hiệu quả.
   - Xếp ưu tiên theo thiệt hại ước tính.
   - "Vì sao doanh số thay đổi".
4. **Một trang cho mỗi shop:**
   - Cảnh báo.
   - Bảng chỉ số: ngày so với cùng ngày tháng trước; so với hôm qua; so với trung vị cùng thứ 4 tuần; MTD so với tháng trước.
   - Biểu đồ 28 ngày; "vì sao thay đổi"; tóm tắt 7 ngày.
5. **Phụ lục chi tiết:** mọi brand và từng shop; ngày, 7 ngày, MTD; số hiện tại, số kỳ trước, chênh lệch.
6. **Phương pháp và ngưỡng:** QT-01 đến QT-11.

Chỉ số trong bảng: doanh số, số đơn, khách vào, người mua, lượt xem trang, số sản phẩm bán, tỉ lệ thêm giỏ, ROAS, chi phí quảng cáo, % GMV quảng cáo, GMV theo từng kênh.

Đơn vị: VND; M = triệu, B = tỷ. Ngôn ngữ báo cáo mẫu: tiếng Anh.

## 10. Câu hỏi chưa trả lời
- [x] Công thức NMV là gì? → Số tiền thực nhận trên mỗi đơn, sau khi trừ mọi chi phí (QT-13). Còn chưa rõ các khoản trừ.
- [x] Dự báo doanh số tháng tính thế nào? → 1–2 cách đơn giản trước (QT-18).
- [x] R6: ngưỡng 92% dùng làm gì? → Ngưỡng tuỳ chỉnh được, không cần đi sâu.
- [x] "Người phụ trách shop" là ai? → Nhân viên Vận hành phụ trách brand đó.
- [x] "Người phụ trách kênh" là ai? → Trưởng phòng của kênh, CC nhân viên Vận hành của shop (QT-15).
- [x] "Người phụ trách dữ liệu" (cảnh báo DATA) là ai? → Không gửi riêng; số liệu đáng ngờ đưa hết lên dashboard chung (QT-11).
- [x] Kênh Affiliate do ai phụ trách? → Trưởng Affiliate, team Booking KOL/KOC. Yếu tố khác → nhân viên Vận hành (QT-15).
- [x] Team Booking KOL/KOC thuộc phòng nào? → Phòng riêng (2026-12-04).
- [x] Trưởng Affiliate có phải trưởng phòng Booking KOL/KOC không? → Đúng, là một người (OQ-006).
- [x] Ai được sửa bộ ngưỡng cảnh báo? → Dev và Trưởng phòng Vận hành (QT-16).
- [x] F-07 ghi "so với hôm qua", nhưng báo cáo mẫu so với cùng ngày tháng trước và trung vị cùng thứ. Có cần thêm so với hôm qua không? → Có, thêm (QT-01).
- [x] Cảnh báo có cần trạng thái xử lý không? → Có, nhưng giai đoạn sau; giai đoạn đầu chỉ bật cảnh báo (QT-17).
- [ ] Giai đoạn sau: các bước xử lý, xác nhận cụ thể; quá hạn thì báo ai. → Để giai đoạn sau (QT-17).
- [x] TikTok Shop có báo cáo tương tự không? → Có, dùng bộ quy tắc chung; tách chỉ số riêng (QT-14).
- [x] Phiên bản ngưỡng: mỗi lần đổi ngưỡng có tạo phiên bản mới, ghi ngày hiệu lực không (QT-16)? → Không; sửa đè, lưu lịch sử ai sửa.
- [x] Báo cáo có gửi đi đâu không? → Tóm tắt AI gửi Zalo (F-09), làm đơn giản; chi tiết xem trên dashboard.
- [x] Target tháng đặt theo brand hay shop, GMV hay NMV? → Cả brand và shop, cả GMV và NMV (QT-19).
- [x] Target brand có bắt buộc bằng tổng target các shop không? → Không; hiện chênh lệch (QT-19).
