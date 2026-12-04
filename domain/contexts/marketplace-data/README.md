# Dữ liệu sàn

> Trạng thái: Nháp (đã đủ 11 bước, chuyên gia xác nhận tóm tắt 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Lấy dữ liệu bán hàng từ các sàn thương mại điện tử về một chỗ để các vùng khác (báo cáo, quảng cáo, trợ lý AI) dùng. Tính năng: F-01 (Shopee, cho 8 brand: sản phẩm, đơn hàng, quảng cáo, Live, Video, Affiliate, hoàn/huỷ, tiền về ví), F-02 (TikTok Shop: tổng quan, quảng cáo GMV Max). Làm Shopee và TikTok Shop trước; Lazada để sau.

Hiện tại (theo lời chuyên gia):
- Chuyên gia (Dev) có một công cụ tự viết, tự đăng nhập vào từng shop trên trang người bán và lấy số liệu về hằng ngày.
- Dự định nâng cấp công cụ này sang lấy dữ liệu qua kết nối chính thức của sàn (API).

Cách lấy dữ liệu (chuyên gia quyết định):
- Việc lấy dữ liệu từ sàn do một công cụ riêng bên ngoài hệ thống ERP làm. Công cụ đó đẩy dữ liệu vào một kho dữ liệu chung.
- Hệ thống ERP chỉ đọc từ kho dữ liệu đó, không tự lấy trực tiếp từ sàn.
- Công cụ chỉ lấy dữ liệu thô; mọi chỉ số, cảnh báo do ERP tự tính (vùng Báo cáo QT-00, chuyên gia chốt 2026-12-04).

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Brand | `Brand` | Nhãn hiệu. Một brand thường có 1–3 shop (gian hàng) trên các sàn, có thể nhiều shop trên cùng một sàn | Anker | Shop |
| Shop (gian hàng) | `Shop` | Gian hàng của một brand trên một sàn (Shopee, TikTok Shop, Lazada). Số shop mỗi brand linh hoạt | Anker có 2 shop trên Shopee: Anker 1, Anker 2 | Brand |

## 3. Đối tượng
### Đơn hàng (từ sàn)
- **Là gì:** đơn hàng khách đặt trên một shop của sàn.
- **Thông tin cần lưu:** lấy tất cả những gì sàn cung cấp được (chuyên gia yêu cầu). Danh sách cụ thể: Chưa có.
- **Ai tạo / ai sửa / ai xem / ai xoá:** do công cụ lấy dữ liệu đưa vào; chỉ Dev và CEO sửa (QT-07 vùng Tổ chức); ai cũng xem được (QT-04 vùng Tổ chức).

Các loại dữ liệu khác của F-01 (sản phẩm, quảng cáo, Live, Video, Affiliate, hoàn/huỷ, tiền về ví) và F-02: Chưa có chi tiết.

## 4. Vòng đời / trạng thái
Trạng thái của một lần đồng bộ (theo lời chuyên gia):
- **Đang đồng bộ**
- **Thành công**
- **Đang thử lại**: lần trước lỗi, chờ 30 phút để thử lại.
- **Lỗi đồng bộ**: đã thử lại 2–3 lần vẫn lỗi; cần người xử lý tay.

Tên chính xác của các trạng thái: Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Đồng bộ mỗi sáng 07:30, có nút cập nhật khi cần
- **Thì:** mỗi ngày dữ liệu sàn được lấy về một lần vào 07:30 sáng, trước giờ đi làm. Khi đang dùng, người dùng bấm nút cập nhật để lấy dữ liệu mới nhất ngay lúc đó.
- **Ví dụ:** 07:30 sáng 03/12 hệ thống lấy dữ liệu về; đầu giờ làm mọi người xem được kết quả trọn ngày 02/12. 14:00 cùng ngày, Quản lý nhóm Vận hành bấm cập nhật để xem đơn hàng sáng nay của shop Anker trên Shopee.
- **Ghi chú:** nút cập nhật cần lấy dữ liệu qua kết nối chính thức của sàn (API). Cách hiện tại (tự đăng nhập từng shop) chỉ lấy mỗi ngày một lần.
- **Ai được bấm cập nhật:** chỉ cấp quản lý (Quản lý nhóm, trưởng bộ phận) và Ban Giám đốc. Nhân viên thường không bấm được.
- **Giới hạn:** tối đa 1 lần mỗi 5 phút (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-02: Đồng bộ lỗi thì thử lại, quá số lần thì báo lỗi để xử lý tay
- **Khi:** lần đồng bộ 07:30 bị lỗi (ví dụ shop bị đăng xuất, sàn bị lỗi).
- **Thì:** hệ thống tự thử lại sau mỗi 30 phút, tối đa 3 lần (chuyên gia để tuỳ, 2 hay 3 lần đều được; chọn 3). Nếu vẫn lỗi, hệ thống ghi trạng thái **Lỗi đồng bộ** để người phụ trách vào xử lý tay.
- **Ví dụ:** 07:30 sáng 03/12, shop Anker trên Shopee bị đăng xuất nên đồng bộ lỗi. 08:00 thử lại lần 1, lỗi. 08:30 thử lại lần 2, lỗi. 09:00 thử lại lần 3, vẫn lỗi → shop Anker Shopee hiện "Lỗi đồng bộ", Dev hoặc quản lý đăng nhập lại shop và cho đồng bộ lại bằng tay.
- **Ai xử lý tay:** Dev và quản lý. Dev cấp thêm cho quản lý chức năng xử lý lỗi đồng bộ (vốn là chức năng của Dev) để quản lý tự sửa được.
- **Cách xử lý tay, theo thứ tự:**
  1. Bấm đồng bộ lại.
  2. Nếu vẫn không được: tải file Excel báo cáo từ sàn về rồi nhập vào hệ thống.
- **Ví dụ (tiếp):** 09:15 Quản lý nhóm phụ trách Anker bấm đồng bộ lại, vẫn lỗi. Quản lý tải file Excel đơn hàng ngày 02/12 từ Shopee Anker và nhập vào; báo cáo có đủ số liệu 02/12.
- **Ghi chú:** đây là ngoại lệ của vùng Tổ chức QT-07 (dữ liệu đồng bộ chỉ Dev và CEO sửa): quản lý được nhập file từ sàn khi đồng bộ lỗi.
- **Số nhập tay:** có ghi chú "nhập tay". Sau đó Dev hoặc trưởng phòng làm bước **thống nhất dữ liệu**: thay số nhập tay trên dashboard bằng số chuẩn.
- **Ghi chú:** bước thống nhất có thể làm ở một công cụ khác, rồi tích hợp kết quả vào dashboard.
- **Số chuẩn:** lấy theo lần đồng bộ thành công tiếp theo (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-03: Đang lỗi thì báo cáo ghi rõ chưa cập nhật, dữ liệu để trống
- **Khi:** một shop đang ở trạng thái Lỗi đồng bộ.
- **Thì:** báo cáo vẫn hiện số liệu cũ đã có, kèm dòng ghi rõ shop đó chưa cập nhật. Phần dữ liệu còn thiếu thì để trống, không ghi chữ báo lỗi vào ô dành cho con số, vì như vậy các công thức tính toán sẽ bị lỗi.
- **Ví dụ:** 09:00 sáng 03/12, shop Anker Shopee vẫn Lỗi đồng bộ sau 3 lần thử. Báo cáo hiện số liệu tới hết ngày 01/12 kèm dòng "Shop Anker Shopee chưa cập nhật từ 02/12". Doanh số ngày 02/12 của shop này để trống, không ghi "lỗi". Tổng doanh số các shop vẫn cộng được bình thường.

## 6. Vai trò và quyền
Bấm nút cập nhật: cấp quản lý và Ban Giám đốc (QT-01).
Dữ liệu đồng bộ chỉ Dev và CEO sửa được (xem `contexts/organization/README.md`, QT-07). Ai cũng xem được báo cáo bán hàng của mọi brand (QT-04 vùng Tổ chức).

## 7. Thông báo
| Khi nào | Báo ai | Báo qua đâu |
|---|---|---|
| Đồng bộ ở trạng thái Lỗi đồng bộ | Mọi người xem dashboard | Hiện ngay trên dashboard hằng ngày: hệ thống đang lỗi ở phần nào (shop/brand nào) |

Mục đích: người dùng số liệu biết dữ liệu nào đang lỗi để tự loại ra. Ví dụ: có 5 brand, 4 brand bình thường, 1 brand lỗi → người xem chỉ cần bỏ số của brand lỗi ra, số của 4 brand kia vẫn dùng được.

Chỉ hiện trên dashboard, không báo riêng (agent đề xuất, chuyên gia đồng ý 2026-12-04).

## 8. Liên quan tới vùng khác
| Vùng | Dùng dữ liệu sàn để làm gì |
|---|---|
| Dashboard & báo cáo (`reporting`) | Báo cáo kết quả bán hàng; hiện trạng thái lỗi đồng bộ (mục 7) |
| Quảng cáo (`advertising`) | Báo cáo quảng cáo |
| KPI (`kpi`) | Tính KPI |
| Trợ lý AI (`ai-assistant`) | Phân tích, tìm insight, dự báo (xem mục 9) |

## 9. Số liệu và báo cáo
Chỉ số sàn đưa ra chỉ là chỉ số cơ bản. Chuyên gia muốn hệ thống phân tích thêm để tìm insight:
- So sánh ngày này với ngày trước.
- So sánh với trung vị, với trung bình.
- So sánh top xu hướng (top trend).
- Dự báo doanh số dựa trên dữ liệu có sẵn.
- Dùng kỹ năng AI và phân tích dữ liệu.

Chi tiết từng báo cáo sẽ làm rõ ở vùng Dashboard & báo cáo (`reporting`).

## 10. Câu hỏi chưa trả lời
- [x] Một brand có thể có nhiều shop trên cùng một sàn không? → Có, linh hoạt. Ví dụ Anker có Anker 1, Anker 2 trên Shopee.
