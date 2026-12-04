# Công việc & dự án

> Trạng thái: Nháp (đã đủ 11 bước, chuyên gia xác nhận tóm tắt 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Giao và theo dõi việc giữa các phòng ban ngay trên hệ thống (F-15: giao việc, dự án, kanban), để không còn cảnh "việc ai người nấy làm, không biết việc của nhau" và sót tin nhắn. Mức ưu tiên: Phải có, nhưng chưa ưu tiên cao; chỉ cần nghiệp vụ cơ bản trước. Ai dùng: tất cả phòng ban.

Hiện tại (theo lời chuyên gia): giao việc giữa các phòng chủ yếu bằng miệng hoặc chat Zalo.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Việc | `Task` | Một đầu việc được giao cho một người, có hạn chót | Làm banner Anker cho Sale 12.12 (ví dụ) | Việc đang chờ bạn: chỉ là danh sách gom chung trên màn hình tổng quan, không phải Việc (OQ-001) |
| Dự án | `Project` | Nhóm nhiều việc của nhiều phòng cho cùng một mục tiêu; mở ra thấy mọi việc bên trong và tiến độ chung | Sale 12.12 Anker: làm banner (Thiết kế), quay video (Video), set quảng cáo (Performance) — ví dụ chuyên gia xác nhận | Việc |

## 3. Đối tượng
### Việc (`Task`)
- **Là gì:** một đầu việc giao cho một người.
- **Thông tin cần lưu:**

  | Thông tin | Ý nghĩa | Bắt buộc? | Ví dụ |
  |---|---|---|---|
  | Tên việc | | Chưa rõ | Làm banner Anker Sale 12.12 |
  | Người giao | | Chưa rõ | Nhân viên Vận hành phụ trách Anker |
  | Người nhận | | Chưa rõ | Nhân viên Thiết kế |
  | Hạn chót | | Chưa rõ | 08/12/2026 |
  | Brand | | Chưa rõ | Anker |
  | File đính kèm | | Chưa rõ | Link Google Drive |
  | Mức ưu tiên | | Chưa rõ | Cao |

- **Ai tạo:** người nhận việc tự tạo (khi được giao bằng miệng), hoặc cấp trên tạo.
- **Ai xem:** theo QT-04. **Ai sửa / ai xoá:** Chưa có.

### Dự án (`Project`)
- **Là gì:** nhóm nhiều việc của nhiều phòng cho cùng một mục tiêu. Mở dự án ra thấy mọi việc bên trong và tiến độ chung.
- **Thông tin cần lưu, ai tạo:** Chưa có.

## 4. Vòng đời / trạng thái
### Việc
Trạng thái: **Cần làm**, **Đang làm**, **Xong**, **Tạm dừng**, **Huỷ**, **Đang trễ hạn**.

| Từ trạng thái | Sang trạng thái | Khi nào / ai làm | Điều kiện |
|---|---|---|---|
| (mới) | Cần làm | Người nhận hoặc cấp trên tạo việc (QT-01) | |
| Cần làm | Đang làm | Người nhận bắt đầu làm | |
| Đang làm | Xong | Người nhận làm xong; không cần duyệt (QT-02) | |
| Cần làm, Đang làm | Tạm dừng | Người nhận việc, hoặc trưởng phòng/cấp quản lý | |
| Tạm dừng | Đang làm | Người nhận việc, hoặc trưởng phòng/cấp quản lý (chưa hỏi lại) | |
| Bất kỳ (chưa Xong) | Huỷ | Người nhận việc, hoặc trưởng phòng/cấp quản lý | |
| Cần làm, Đang làm | Đang trễ hạn | Hệ thống tự chuyển | Quá hạn chót mà chưa Xong |
| Đang trễ hạn | Xong hoặc Huỷ | Cấp trên duyệt đóng hoặc huỷ (QT-03) | |

Chưa rõ: việc đang Tạm dừng mà quá hạn thì có thành Đang trễ hạn không; gia hạn hạn chót được không.

## 5. Quy tắc nghiệp vụ
### QT-01: Người nhận hoặc cấp trên tạo việc
- **Thì:** việc giao bằng miệng thì người nhận tự tạo việc trên hệ thống; cấp trên cũng có thể tự tạo việc rồi giao.
- **Ví dụ (giả định):** sáng 02/12 Trưởng phòng Vận hành dặn miệng nhân viên Thiết kế làm banner Anker Sale 12.12, hạn 08/12. Nhân viên Thiết kế tự tạo việc, ghi người giao là Trưởng phòng Vận hành. Hoặc Trưởng phòng Vận hành tự tạo việc và giao cho nhân viên Thiết kế.
- **Chưa rõ:** nhân viên có được tạo việc giao cho người phòng khác không; người giao có được báo khi người nhận tự tạo việc không.

### QT-02: Làm xong không cần duyệt kết quả
- **Thì:** việc làm xong thì đóng, không cần người giao duyệt kết quả.
- **Ví dụ (giả định):** nhân viên Thiết kế nộp banner ngày 07/12, chuyển việc sang Xong; việc đóng luôn.
- **Ghi chú:** danh sách tính năng F-15 ghi "duyệt kết quả"; chuyên gia nói có thể không cần.

### QT-03: Việc quá hạn thành "Đang trễ hạn", cấp trên quyết đóng hay huỷ
- **Khi:** việc quá hạn chót mà chưa Xong.
- **Thì:** hệ thống chuyển việc sang "Đang trễ hạn". Hai bên trao đổi xử lý với nhau; cấp trên có thể duyệt đóng việc hoặc huỷ việc.
- **Ví dụ (giả định):** việc làm banner Anker hạn 08/12; hết ngày 08/12 chưa Xong → 09/12 hệ thống chuyển "Đang trễ hạn". Trưởng phòng Thiết kế xem lại: banner đã gửi qua Zalo nên duyệt đóng; hoặc Sale đã qua nên huỷ.
- **Ghi chú:** chuyên gia muốn có các tính năng tuỳ chỉnh cho việc.
- **Thông báo:** báo người giao và cấp trên của người nhận (mục 7).
- **Chưa rõ:** "cấp trên" được duyệt đóng/huỷ là cấp trên của người nhận hay người giao.

### QT-04: Xem việc theo phòng ban và theo brand
- **Thì:** mỗi người xem được:
  - việc trong nội bộ phòng mình;
  - việc của các phòng liên quan, nếu việc đó thuộc brand mình phụ trách.
- **Ví dụ (giả định):** nhân viên Vận hành phụ trách Anker xem được mọi việc của phòng Vận hành, và việc của Marketing gắn brand Anker (ví dụ "set quảng cáo Anker Sale 12.12"). Không xem được việc Marketing gắn brand Sharp.
- **Ban Giám đốc:** xem được hết việc của mọi phòng.
- **Trưởng phòng:** chỉ xem việc trong phòng mình (cộng việc theo brand như trên, nếu có phụ trách brand).
- **Chưa rõ:** việc không gắn brand thì người phòng khác có xem được không.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Nhân viên | Tạo việc mình được giao (QT-01); chuyển trạng thái việc mình nhận, kể cả Tạm dừng, Huỷ; xem việc theo QT-04 | Xem việc phòng khác không thuộc brand mình |
| Trưởng phòng / cấp quản lý | Tạo và giao việc; Tạm dừng, Huỷ việc; duyệt đóng hoặc huỷ việc trễ hạn (QT-03); xem việc trong phòng | Xem việc phòng khác (trừ theo brand) |
| Ban Giám đốc | Xem mọi việc của mọi phòng | |

## 7. Thông báo
| Khi nào | Báo ai |
|---|---|
| Được giao việc mới | Người nhận |
| Trước hạn chót 1 ngày | Người nhận |
| Việc chuyển sang Đang trễ hạn | Người giao và cấp trên của người nhận |
| Việc Xong | Người giao |

Báo qua đâu (trong hệ thống, Zalo…): Chưa có.

## 8. Liên quan tới vùng khác
Chưa có

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [x] Các trạng thái của một việc? → Cần làm, Đang làm, Xong, Tạm dừng, Huỷ, Đang trễ hạn (mục 4).
- [x] Quá hạn thì sao? → Thành Đang trễ hạn; cấp trên duyệt đóng hoặc huỷ (QT-03).
- [x] Ai được Tạm dừng, Huỷ việc? → Người nhận việc, hoặc trưởng phòng/cấp quản lý.
- [x] Ai xem được việc của ai? → Theo phòng ban và theo brand (QT-04).
- [x] "Dự án" khác "việc" thế nào? → Dự án gom nhiều việc của nhiều phòng, có tiến độ chung.
