# Ghi chú kiến trúc từ research

Không phải thiết kế chốt, chỉ là hệ quả rút ra từ việc research các API, để dev cân nhắc sớm.

## 1. Hai khối rất khác nhau
| Khối | Tính năng | Bản chất |
|---|---|---|
| **ERP vận hành** | F-15–F-21, F-31, F-32, F-36, F-37 | Ứng dụng nghiệp vụ: form, luồng duyệt, phân quyền. Rủi ro thấp, tự xây được. |
| **Nền tảng dữ liệu** | F-01–F-14, F-22–F-25, F-33–F-35 | Đồng bộ từ ~10 nguồn bên ngoài, lưu lịch sử, tính chỉ số, cảnh báo. Rủi ro cao, phụ thuộc bên thứ ba. |

→ Nên tách thành hai phần độc lập (có thể chung database / chung đăng nhập), để khối ERP không phải chờ khối dữ liệu.

## 2. Đồng bộ dữ liệu
- **Mỗi nguồn một connector** với cùng giao diện: lấy token → kéo dữ liệu theo khoảng thời gian → lưu bản gốc (raw) → chuẩn hoá. Lưu raw để tính lại khi đổi công thức.
- **Token**: Shopee hết hạn ~4 giờ (xem `shopee.md`), mỗi shop một token → cần một chỗ quản lý token + refresh tự động + cảnh báo khi shop huỷ uỷ quyền. Liên quan F-29 (kho mật khẩu): token và secret phải nằm trong secret manager, không để trong Google Sheet.
- **Giới hạn lịch sử**: Shopee Ads chỉ giữ ~180 ngày → **bật đồng bộ càng sớm càng tốt**, kể cả trước khi có giao diện, để không mất dữ liệu.
- **"Thời gian thực"**: phần lớn API báo cáo là theo ngày; đơn hàng có thể gần thời gian thực qua push/webhook. Cần chốt với chuyên gia độ trễ chấp nhận được (đã ghi trong review lần 1).
- **Quy mô**: chuyên gia nói riêng brand Anker khoảng 50.000 đơn/tháng, tức 8 brand có thể vài trăm nghìn đơn/tháng, vài triệu dòng/năm kèm item, hoàn huỷ. PostgreSQL xử lý tốt; dashboard nên đọc từ bảng tổng hợp sẵn theo ngày/brand/sàn thay vì quét đơn thô.

## 3. Mua hay tự xây phần đồng bộ sàn
| Phương án | Ưu | Nhược |
|---|---|---|
| Tự xây connector | Toàn quyền dữ liệu, chạy trên server riêng (F-28) | Mất nhiều công nhất; phải theo kịp thay đổi API; đăng ký developer, duyệt app |
| ERP sàn có sẵn (VD BigSeller, đã là đối tác Shopee và có AMS) [1] | Có ngay đồng bộ đơn/kho/affiliate | Dữ liệu nằm ở bên khác; cần kiểm tra có API xuất dữ liệu không |
| Connector dữ liệu (Supermetrics, Windsor, Adriel…) có sẵn Shopee Ads, TikTok GMV Max [2][3] | Nhanh cho phần quảng cáo | Phí theo tháng; dữ liệu đi qua bên thứ ba; mâu thuẫn với F-28 |

Đề xuất: tự xây cho **Shopee + TikTok Shop** (lõi kinh doanh, cần sâu), cân nhắc connector có sẵn cho **quảng cáo** ở giai đoạn đầu, đánh giá lại sau.

## 4. Thứ tự gợi ý (để thảo luận, chưa chốt)
1. Đăng ký developer Shopee/TikTok + bật đồng bộ thô (chạy ngầm, chưa cần giao diện).
2. Song song: ERP lõi (tổ chức, vai trò, giao việc, duyệt). Phần này không phụ thuộc bên ngoài.
3. Dashboard bán hàng từ dữ liệu đã tích luỹ.
4. Quảng cáo, cảnh báo, tóm tắt AI.
5. Kế toán, kho, các kết nối còn lại.

## Nguồn
1. BigSeller, AMS Shopee: https://www.bigseller.com/blog/articleDetails/4843/Shopee-Affiliate-Marketing-Management.htm
2. Adriel, Shopee Ads: https://docs.adriel.com/data-sources/o-z/shopee-ads/data-reference
3. Supermetrics, TikTok GMV Max: https://docs.supermetrics.com/docs/tiktok-ads-smart-ads-and-gmv-max-campaign-reporting-august-10-2026
