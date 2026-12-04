# Trợ lý AI

> Trạng thái: Nháp | Người cung cấp: chuyên gia nghiệp vụ | Cập nhật: 2026-12-04

## 1. Mục đích
Cho mọi người hỏi số liệu và hỏi quy trình bằng lời thường thay vì tự mở nhiều file, nhiều ứng dụng. Cách làm chuyên gia đề xuất: cắm thẳng Claude vào ERP để trợ lý đọc được dữ liệu và tài liệu trong ERP, nhờ vậy giải quyết được nhiều việc ngay. Gồm các tính năng F-22 đến F-26 (F-26 chatbot trực đêm: để sau).

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Trợ lý AI | `AiAssistant` | Claude được kết nối vào ERP, trả lời câu hỏi số liệu và câu hỏi về tài liệu nội bộ theo quyền của người hỏi | "Doanh số Anker trên Shopee hôm qua bao nhiêu?" | Chatbot trực đêm (F-26, trả lời khách ngoài, để sau) |

## 3. Đối tượng
### Nhật ký câu hỏi (`AiQueryLog`)
- **Là gì:** ghi lại mỗi câu hỏi gửi trợ lý.
- **Thông tin cần lưu:**

  | Thông tin | Ý nghĩa | Bắt buộc? | Ví dụ |
  |---|---|---|---|
  | `askedBy` | Ai hỏi | Có | Nhân viên phụ trách Anker (giả định) |
  | `question` | Câu hỏi | Có | "Doanh số Anker trên Shopee hôm qua bao nhiêu?" |
  | `askedAt` | Lúc hỏi | Có | 2026-12-04 09:15 (giả định) |

- **Ai tạo / ai sửa / ai xem / ai xoá:** hệ thống tự tạo; không ai sửa; chỉ Ban giám đốc xem; xoá: Chưa có.

### Mức bảo mật (`ConfidentialityLevel`)
- **Là gì:** mức gắn cho tài liệu và số liệu trong ERP, quyết định ai xem được (kể cả qua trợ lý).
- Ba mức: Chung, Phòng ban, Mật (xem QT-04).

## 4. Vòng đời / trạng thái
Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Trợ lý đọc dữ liệu ERP qua Claude
- **Khi:** một người hỏi trợ lý một câu về số liệu.
- **Nếu:** số liệu có trong ERP.
- **Thì:** trợ lý (Claude kết nối vào ERP) tự tra dữ liệu ERP và trả lời bằng lời thường.
- **Ví dụ (giả định):** nhân viên phụ trách brand Anker hỏi "Doanh số Anker trên Shopee hôm qua bao nhiêu?", trợ lý trả lời "Hôm qua Anker trên Shopee bán 120 đơn, doanh số 85.000.000đ".

### QT-02: Tài liệu nội bộ nằm hết trong ERP
- **Khi:** cần cho chatbot nội bộ trả lời về SOP, bảng giá, phí sàn, chính sách brand.
- **Thì:** tất cả tài liệu này được để trong ERP; chatbot đọc từ ERP.
- **Ví dụ (giả định):** nhân viên hỏi "Phí sàn Shopee ngành điện tử là bao nhiêu?", chatbot trả lời theo tài liệu phí sàn trong ERP.

### QT-03: Trợ lý theo quyền của người hỏi
- **Khi:** một người hỏi trợ lý.
- **Nếu:** thông tin thuộc mức bí mật cao hơn quyền của người đó.
- **Thì:** trợ lý chặn lại, không trả lời phần đó. Câu hỏi đi từ quản lý cấp cao thì được đi sâu hơn.
- **Ví dụ (giả định):** CEO hỏi "Lợi nhuận tháng 11 của brand Anker?" thì trợ lý trả lời; nhân viên hỏi cùng câu thì trợ lý báo không có quyền xem.

### QT-04: Ba mức bảo mật (agent đề xuất, chuyên gia đồng ý 2026-12-04)
- **Khi:** tài liệu hoặc số liệu được đưa vào ERP.
- **Thì:** người đưa lên chọn một mức: **Chung** (mọi người xem), **Phòng ban** (người trong phòng, trưởng phòng, Ban giám đốc), **Mật** (chỉ Ban giám đốc). Không chọn thì mặc định **Phòng ban**.
- **Ví dụ (giả định):** SOP đóng gói hàng là Chung; ngân sách quảng cáo phòng Marketing là Phòng ban; lợi nhuận, lương là Mật.

### QT-05: Trợ lý không trả lời quá quyền mở ERP (agent đề xuất, chuyên gia đồng ý 2026-12-04)
- **Khi:** một người hỏi trợ lý.
- **Thì:** trợ lý chỉ trả lời những gì chính người đó tự mở ERP cũng xem được.
- **Ví dụ (giả định):** nhân viên chỉ phụ trách Anker hỏi doanh số brand khác thì trợ lý báo không có quyền xem.

### QT-06: Ghi nhật ký câu hỏi (agent đề xuất, chuyên gia đồng ý 2026-12-04)
- **Khi:** có người hỏi trợ lý.
- **Thì:** ghi ai hỏi, hỏi gì, lúc nào. Chỉ Ban giám đốc xem nhật ký.
- **Ví dụ (giả định):** ngày 04/12 nhân viên A hỏi 5 câu; CEO mở nhật ký thấy đủ 5 câu kèm giờ hỏi.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Ban giám đốc | Hỏi mọi mức (Chung, Phòng ban, Mật); xem nhật ký câu hỏi | Chưa có |
| Trưởng phòng | Hỏi mức Chung và Phòng ban của phòng mình | Không xem mức Mật, không xem nhật ký |
| Nhân viên | Hỏi trong phạm vi tự xem được trên ERP (mức Chung, Phòng ban của phòng mình, brand mình phụ trách) | Không xem mức Mật, không xem nhật ký |

## 7. Thông báo
Chưa có.

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Tổ chức (`organization`) | Quyền của người hỏi quyết định trợ lý trả lời tới đâu | Nhân viên bị chặn thông tin cấp cao |
| Dữ liệu sàn (`marketplace-data`), Báo cáo (`reporting`) | Nguồn số liệu để trợ lý trả lời | Doanh số Anker trên Shopee |
| Tài liệu (`documents`) | Nơi để SOP, bảng giá, phí sàn, chính sách brand | Chatbot đọc tài liệu phí sàn |

## 9. Số liệu và báo cáo
Chưa có.

## 10. Câu hỏi chưa trả lời
- [ ] Mức chi phí AI tối đa (liên quan F-30).
