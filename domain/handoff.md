# Bàn giao cho dev

> Ngày: 2026-12-04 | Người bàn giao: chuyên gia nghiệp vụ (qua buổi phỏng vấn) | Trạng thái các vùng: Nháp

## 1. Định hướng bản đầu
- Làm đủ **nghiệp vụ cơ bản** trước, thiết kế để mở rộng sang nghiệp vụ chuyên sâu sau. Chưa đi sâu chi tiết.
- Phần chuyên sâu (cảnh báo, NMV, dự báo…) dùng cách đơn giản đã ghi trong từng vùng; công thức cần **sửa được** khi công ty điều chỉnh.
- Các quyết định ghi "(agent đề xuất, chuyên gia đồng ý 2026-12-04)" là gói đơn giản cho bản đầu. Làm các con số và quy tắc này thành **cấu hình**, sửa được không cần code lại; chuyên gia không cần xem lại trước, dùng thử rồi chỉnh.
- Chỉ số và cảnh báo do ERP tự tính từ dữ liệu thô; công cụ lấy dữ liệu chỉ lấy dữ liệu (`contexts/reporting/` QT-00).
- Luồng duyệt tiền: 1 người duyệt đầu do người gửi chọn → Kế toán trưởng → CFO → CEO (`contexts/approval/` QT-02).
- Quyền theo vùng quyền, làm rộng; dev đề xuất danh sách (`contexts/organization/` QT-10).
- Tóm tắt sáng gửi qua Zalo bot (`contexts/integrations/` QT-05).
- Chuyên gia (2026-12-04): cái gì liên quan tới kết nối API bên thứ ba thì nâng cấp sau. Ví dụ: tạo quảng cáo từ ERP qua Meta (`contexts/advertising/` QT-02); gửi tóm tắt sáng qua Zalo bot, bản đầu chỉ hiện trên dashboard (F-09).

## 2. Đọc theo thứ tự
`overview.md` → `glossary.md` → `README.md` (16 vùng) → `features.md` (37 tính năng, mức ưu tiên) → `contexts/<vung>/README.md`. Mỗi QT-xx có ví dụ: dùng làm test case.

## 3. Dev cần đề xuất
- OQ-007: máy chủ thuê ngoài hay đặt tại công ty (kèm chi phí, ưu nhược) — `open-questions.md`.
- Ước tính chi phí AI thực tế so với trần 10.000.000đ/tháng — `contexts/platform/` QT-07.
- NMV bản 1: cột tính riêng, NMV = GMV − giá trị đơn hoàn/huỷ (trừ thêm phí sàn, voucher nếu có dữ liệu) — `contexts/reporting/` QT-13.
- Công thức tách "doanh số vì sao thay đổi" (QT-12) và danh sách chỉ số riêng từng sàn (QT-14) — `contexts/reporting/`.

## 4. Để sau (không làm ở bản đầu)
- Thu chi, tạm ứng, đề nghị thanh toán: đã có trên MISA, team Kế toán xử lý sau (`contexts/finance/`, `contexts/organization/` QT-06, `contexts/approval/` QT-02).
- Xử lý/xác nhận cảnh báo (`contexts/reporting/` QT-17); nhắn tin nội bộ; danh sách biểu mẫu; đào tạo; mẫu phân tích thay Lark; Excel offline của Supply Chain; chép quy trình duyệt DingTalk.
- Phiếu kho, mua hàng, trả hàng vẫn làm trên Seven Seas; hệ thống chỉ lấy số tồn.
- Lương, phiếu lương: chưa đưa vào hệ thống; khi hệ thống ổn mới thêm (`contexts/organization/` QT-05, OQ-010).

## 5. Còn chưa rõ (nhỏ, không chặn bản đầu)
- Duyệt: việc liên quan nhiều phòng ai duyệt (QT-01); hạn 15 ngày có sửa theo loại giấy tờ không (QT-06).
- Báo cáo: NMV có trừ chi phí quảng cáo không, bao lâu thì đơn ngừng điều chỉnh (QT-13); ngưỡng TikTok có giống Shopee không (QT-14); file Excel B2B đưa vào hệ thống bằng cách nào (QT-21).
- Công việc: người giao có được báo khi người nhận tự tạo việc không.
- Kho dữ liệu chung có những bảng gì: hai dev trao đổi trực tiếp.

Gặp chỗ chưa rõ khác: ghi vào `open-questions.md`, không tự đoán.

## 6. Chuyển vùng sang "Đã chốt"
Dev mở agent mới, đọc repo, hỏi 3–5 câu nghiệp vụ có ngoại lệ cho từng vùng. Agent trả lời giống chuyên gia → chuyên gia xác nhận → đổi trạng thái vùng thành `Đã chốt`.
