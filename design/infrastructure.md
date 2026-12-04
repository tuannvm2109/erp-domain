# Hạ tầng (OQ-007) và chi phí AI

## 1. Đề xuất máy chủ (trả lời OQ-007)

**Đề xuất: thuê cloud server tại Việt Nam, không đặt máy tại công ty.**

| | Thuê cloud server (VN) | Đặt máy tại công ty |
|---|---|---|
| Chi phí ban đầu | 0 | Mua máy chủ + UPS + thiết bị mạng |
| Hằng tháng | ~1–2,5 triệu đ cho 8 vCPU / 16 GB RAM | Điện, IP tĩnh, đường truyền dự phòng |
| Mất điện, mất mạng, hỏng ổ | Nhà cung cấp lo, có SLA | Công ty tự lo; hệ thống ngừng khi văn phòng mất điện/mạng |
| Truy cập từ xa (sếp ở Trung Quốc, nhân viên ngoài văn phòng) | Sẵn | Phải mở cổng, rủi ro bảo mật |
| Nâng cấp | Vài phút | Mua thêm phần cứng |
| "Server riêng của Eroc" (F-28) | Vẫn là máy riêng, dữ liệu nằm ở VN, chỉ Eroc có quyền | Có |

**Cấu hình khởi đầu:** 8 vCPU, 16 GB RAM, 200 GB SSD/NVMe, Ubuntu LTS, Docker Compose chạy: PostgreSQL, backend, job, ingestion, web.
Quy mô ~70 người dùng và vài trăm nghìn đơn/tháng thì một máy này đủ; khi chậm thì tách PostgreSQL sang máy riêng.

Giá tham khảo trên thị trường (chưa VAT, tháng 12/2026; cần hỏi báo giá thật):

| Nhà cung cấp | Gói | Giá/tháng |
|---|---|---|
| Viettel IDC | T2.Gen 05, 8 vCPU, 120 GB | 2.450.000đ |
| PA Vietnam | Cloud Server Pro #8, 16 GB RAM, 500 GB SSD | 1.946.000đ |
| BKNS | Cloud VPS-VM08, 8 core, 16 GB RAM, 100 GB NVMe | 1.071.000đ |

Khuyên chọn nhà cung cấp lớn (Viettel IDC, VNG Cloud, BizFly, FPT) vì hệ thống chứa dữ liệu kinh doanh và mật khẩu shop; gói rẻ nhất thường dùng chung tài nguyên, hiệu năng không ổn định.

## 2. Sao lưu (platform QT-04)

| Việc | Cách làm |
|---|---|
| Mỗi đêm 01:00 | `pg_dump` toàn bộ database, nén, **mã hoá**, đẩy lên object storage ở nhà cung cấp khác (VD S3-compatible của một cloud VN khác) |
| Giữ 30 bản | Xoá bản > 30 ngày; ghi `platform.backup_run` |
| Lỗi | Báo người phụ trách triển khai (comm.notification + email) |
| Thử khôi phục | Mỗi tháng 1 lần khôi phục bản mới nhất ra máy thử, chạy `99_smoke_test.sql` — sao lưu chưa khôi phục thử thì chưa coi là có |

Chi phí lưu trữ: database vài GB × 30 bản → dưới 100.000đ/tháng.

## 3. Chi phí AI so với trần 10.000.000đ/tháng (platform QT-07)

Giá Claude API (USD / 1 triệu token, theo bảng giá chính thức tháng 12/2026):

| Model | Đầu vào | Đầu ra | Đọc cache | Dùng cho |
|---|---|---|---|---|
| Haiku 5.5 (prompt ≤ 100k token) | $0,10 | $0,50 | $0,01 | Mức **Đơn giản**, tóm tắt sáng |
| Sonnet 5.5 | $2 | $10 | $0,10 | **AI chuyên nghiệp**, bản nháp F-25 |
| Opus 5.5 | $4 | $20 | $0,20 | Không dùng mặc định (gấp đôi Sonnet) |

Giả định khi ước tính (tỉ giá giả định 1 USD ≈ 26.500đ):

| Loại | Mỗi lần | Chi phí/lần |
|---|---|---|
| Câu hỏi mức Đơn giản (Haiku) | 3 lượt gọi model, ~12.000 token vào/lượt (một nửa đọc từ cache), 1.500 token ra | ~$0,0027 (~70đ) |
| Yêu cầu AI chuyên nghiệp (Sonnet) | 5 lượt, ~30.000 token vào/lượt (một nửa từ cache), 4.000 token ra | ~$0,20 (~5.200đ) |
| Tóm tắt sáng 1 brand (Haiku) | 10.000 vào, 500 ra; 8 brand × 30 ngày | ~$0,001 |
| Bản nháp báo cáo/đối soát (Sonnet) | 100.000 vào, 8.000 ra; 30 bản/tháng | ~$0,28 |

| Kịch bản | Đơn giản | Chuyên nghiệp | Tổng/tháng |
|---|---|---|---|
| **Bình thường**: 50 người × 8 câu/ngày; 10 người × 2 yêu cầu chuyên nghiệp/ngày; 22 ngày | 8.800 câu ≈ $24 | 440 yêu cầu ≈ $87 | **≈ $120 ≈ 3,2 triệu đ** |
| **Dùng nhiều**: 70 người × 12 câu/ngày; 20 người × 3 yêu cầu chuyên nghiệp/ngày | 18.480 câu ≈ $50 | 1.320 yêu cầu ≈ $261 | **≈ $320 ≈ 8,5 triệu đ** |

**Nhận xét:**
- Trần 10 triệu là hợp lý; kịch bản thường dùng khoảng 1/3 trần.
- **~75–80% chi phí đến từ AI chuyên nghiệp.** Cơ chế hạn chế từ 90% (chỉ BGĐ dùng chuyên nghiệp) đánh đúng chỗ.
- Mức Đơn giản rẻ tới mức gần như không cần giới hạn.
- Giảm chi phí: cache phần hướng dẫn + danh sách công cụ (giảm ~90% giá đầu vào phần đó); câu hỏi số liệu trả bằng truy vấn đã tổng hợp sẵn (`sales.shop_daily_metric`) thay vì đưa dữ liệu thô vào model.
- Chi phí thật được đo trong `ai.query_log.cost_vnd` từ tháng đầu; sau 1 tháng điều chỉnh lại trần và giả định này.

## 4. Chi phí vận hành ước tính / tháng

| Hạng mục | Ước tính |
|---|---|
| Cloud server 8 vCPU / 16 GB | 1–2,5 triệu đ |
| Lưu trữ sao lưu | < 0,1 triệu đ |
| Claude API | 3–8,5 triệu đ (trần 10 triệu) |
| Zalo Bot, tên miền, SSL | nhỏ / miễn phí (kiểm lại khi đăng ký) |
| **Tổng** | **~4–11 triệu đ** |

## Nguồn

- Bảng giá Claude API: https://platform.claude.com/docs/en/about-claude/pricing
- Viettel IDC T2.Gen 05: https://www.whtop.com/plans/viettelidc.com.vn/147284
- PA Vietnam Cloud Server Pro #8: https://www.whtop.com/plans/pavietnam.vn/135204
- BKNS Cloud VPS-VM08: https://www.whtop.com/plans/bkns.vn/154090
