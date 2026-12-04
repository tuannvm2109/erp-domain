# Công thức (phần dev đề xuất)

Quy tắc cảnh báo R1–R10, mốc so sánh, ngày sale, thiệt hại ước tính đã có đủ trong `domain/contexts/reporting/` (QT-01..QT-11) và được dùng nguyên văn — file này **không chép lại**.
Ở đây là các công thức `handoff.md` mục 3 giao cho dev. Tất cả là cách đơn giản cho bản đầu, nằm trong cấu hình để sửa.

## 1. Bảng chỉ số chuẩn (`sales.shop_daily_metric`)

| Chỉ số | Công thức | Nguồn |
|---|---|---|
| GMV | `raw.shop_daily.gmv` | sàn |
| Số đơn, người mua, khách vào, lượt xem, SP bán | `raw.shop_daily` | sàn |
| Tỉ lệ chuyển đổi | đơn / khách vào | tính |
| Giá trị đơn TB (AOV) | GMV / đơn | tính |
| Tỉ lệ thêm giỏ | khách thêm giỏ / khách vào | tính |
| Chi phí ads, GMV từ ads | Σ `raw.ads_daily` của các tài khoản ads gắn shop | tính |
| ROAS | GMV từ ads / chi phí ads | tính |
| % GMV từ ads | GMV từ ads / GMV | tính |
| GMV theo kênh | `raw.shop_daily_subchannel` | sàn |

Phép chia cho 0 → để trống (NULL), không ghi 0.

## 2. NMV bản 1 (reporting QT-13, handoff mục 3)

```
NMV ước tính (ngày D, shop S) =
      Σ GMV các đơn đặt ngày D
    − Σ GMV các đơn đó đã huỷ
    − Σ số tiền hoàn của các đơn đó
    − Σ (voucher người bán + phí sàn + hoa hồng affiliate + phí vận chuyển người bán)   ← chỉ khi API có số
```

- **NMV cuối cùng** = Σ `escrow_amount` (tiền sàn trả về ví) khi mọi đơn của ngày D đã `completed`. Lúc đó ghi `nmv_final`.
- Chưa có API (công cụ hiện tại chỉ lấy GMV): NMV ước tính = GMV − `cancelled_gmv` − `returned_gmv` từ `raw.shop_daily`.
- Mỗi lần đồng bộ cập nhật lại đơn 60 ngày gần nhất → NMV các ngày cũ tự điều chỉnh khi khách hoàn hàng.
- **Không trừ chi phí quảng cáo** ở NMV (chưa rõ — handoff mục 5). Lợi nhuận sau quảng cáo để báo cáo riêng.
- Đơn "ngừng điều chỉnh": tạm coi là khi `completed_at` có giá trị và đã qua 15 ngày (setting `nmv.settle_days`), chờ chuyên gia xác nhận.

## 3. "Vì sao doanh số thay đổi" (reporting QT-12)

Doanh số = khách vào × tỉ lệ chuyển đổi × giá trị đơn: `GMV = V × C × A`.
Tách chênh lệch giữa mốc (0) và hôm nay (1) thành 3 phần bằng **phương pháp log (LMDI)** — 3 phần cộng lại đúng bằng tổng chênh lệch, không phụ thuộc thứ tự tách:

```
L       = (GMV1 − GMV0) / (ln GMV1 − ln GMV0)          (nếu GMV1 = GMV0 thì L = GMV0)
Δ_khách = L × ln(V1 / V0)
Δ_CVR   = L × ln(C1 / C0)
Δ_AOV   = L × ln(A1 / A0)
```

Phần có giá trị tuyệt đối lớn nhất là "phần chính". Báo cáo mẫu Anker 01/12 ghi: mốc 166tr, hôm nay 268tr; khách +34,6tr, chuyển đổi +80,9tr, giá trị đơn −13,8tr (cộng lại +101,7tr ≈ 268−166). Chưa có số khách vào/chuyển đổi gốc nên chưa kiểm được công thức trên có ra đúng các số này không.
Thành phần nào bằng 0 hoặc thiếu (VD khách vào = 0): không tách, ghi "không đủ dữ liệu".

> Cần đối chiếu với công cụ hiện tại của chuyên gia: nếu công cụ đang dùng cách tách khác thì số sẽ lệch chút ít. Kiểm bằng ví dụ Anker 01/12 ở trên khi có dữ liệu gốc.

## 4. Chỉ số chung và chỉ số riêng từng sàn (reporting QT-14)

| Nhóm | Chỉ số | Shopee | TikTok Shop |
|---|---|---|---|
| **Chung** (cùng bộ cảnh báo R1–R10) | GMV, NMV, đơn, khách vào, chuyển đổi, AOV, tỉ lệ thêm giỏ, tổng chi ads, ROAS, % GMV từ ads | ✓ | ✓ |
| Riêng: quảng cáo | Chi phí, GMV, ROAS theo loại chiến dịch (Tìm kiếm, Khám phá, GMV Max sản phẩm) | ✓ | |
| | GMV Max: chi phí, GMV, ROAS tách **quảng cáo sản phẩm** và **quảng cáo video/live**; hiệu quả từng video | | ✓ |
| Riêng: kênh | GMV Live, Video, Affiliate, giỏ hàng | ✓ | ✓ |
| | Từng buổi Live, từng video: lượt xem, GMV, đơn | (nếu có API) | ✓ |
| Riêng: affiliate | GMV affiliate, hoa hồng, số KOC ra đơn | ✓ | ✓ |

Ngưỡng TikTok: tạm dùng chung bộ ngưỡng với Shopee (`sales.threshold_set.platform = null`); khi cần tách thì thêm bộ ngưỡng `platform='tiktok_shop'`.

## 5. Dự báo doanh số tháng (reporting QT-18)

| Cách | Công thức | Dùng khi |
|---|---|---|
| `run_rate` (số chính trên dashboard) | MTD / số ngày đã qua × số ngày của tháng | Luôn có |
| `linear_trend` (hiện kèm) | Hồi quy tuyến tính GMV theo ngày trên các ngày đã qua (bỏ ngày sale), cộng dồn tới hết tháng + MTD | Từ ngày 7 của tháng trở đi |

Lưu cả hai vào `sales.monthly_forecast` mỗi ngày.

## 6. Thời điểm tính

```
07:30 đồng bộ xong (hoặc lỗi hết 3 lần)  →  tính shop_daily_metric ngày D-1
→ kiểm chất lượng dữ liệu (QT-11)  →  cảnh báo R1–R10 theo bộ ngưỡng hiệu lực ngày D-1
→ gộp R1+R2, nâng Vàng 2 ngày → Đỏ, hạ sau sale  →  thiệt hại ước tính, xếp việc
→ dự báo  →  bản tin ngày  →  08:30 gửi tóm tắt Zalo
```

Người dùng bấm cập nhật trong ngày: chỉ làm mới số hôm nay (`raw.shop_hourly`), **không** chạy cảnh báo trên số chưa trọn ngày (QT-20 chưa rõ, chọn cách an toàn).
