# Tổ chức & phân quyền

> Trạng thái: Nháp (đã đủ 11 bước, chuyên gia xác nhận tóm tắt 2026-12-03) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-03

## 1. Mục đích
Vùng này ghi lại công ty có những phòng ban, vai trò nào, ai phụ trách brand nào, và ai được xem/làm gì trong hệ thống. Các vùng khác dựa vào đây để biết "ai được xem gì". Cơ cấu tổ chức: xem `domain/overview.md`.

Hiện tại, khi có người mới vào (theo lời chuyên gia):
1. Phòng Nhân sự giới thiệu chung.
2. Quản lý trực tiếp hướng dẫn, mở các tài khoản brand cho người mới, và cho đọc các file làm việc chung.

Ghi chú (chuyên gia xác nhận):
- "Quản lý trực tiếp" là trưởng bộ phận; ở phòng Vận hành là Quản lý nhóm.
- "Mở tài khoản brand" là cấp tài khoản đăng nhập vào gian hàng của brand trên sàn (Shopee, TikTok Shop…).

Về các vị trí trưởng phòng (chuyên gia cho biết):
- Phòng Nội dung thường gọi là Content, làm về viết bài.
- Có thể có song song hai vị trí: trưởng phòng Video và trưởng phòng Content.
- Video là phòng riêng, có trưởng phòng Video riêng (2026-12-04).
- Booking KOL/KOC là phòng riêng; trưởng phòng chính là Trưởng Affiliate. Không có phòng Affiliate riêng (2026-12-04).
- Nhiều khi trưởng phòng Marketing kiêm luôn vị trí trưởng phòng Content hoặc Video. Nghĩa là một người có thể giữ nhiều vị trí trưởng phòng cùng lúc.

Khi có hệ thống mới, ai làm gì với người mới (chuyên gia xác nhận):
- Phòng Nhân sự tạo tài khoản, cho người mới đăng nhập được vào hệ thống với quyền cơ bản (QT-01).
- Quản lý trực tiếp giao brand và thêm quyền cho người đó.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Nhân viên | `Employee` | Người làm việc trong công ty, có tài khoản đăng nhập hệ thống | Chưa có | |
| Quản lý trực tiếp | `directManager` | Người quản lý ngay trên một nhân viên: trưởng bộ phận, hoặc Quản lý nhóm ở phòng Vận hành | Chưa có | Trưởng bộ phận |
| B2B | `BusinessDevelopment` (xem glossary) | Phòng Phát triển kinh doanh: bán sỉ sản phẩm của các nhãn hàng công ty có sang chuỗi bán lẻ | Bán cho Thế Giới Di Động, CellphoneS | Nền tảng B2B trong danh sách nền tảng của brand |

## 3. Đối tượng
### Nhân viên
- **Là gì:** một người làm việc trong công ty, có tài khoản đăng nhập hệ thống.
- **Thông tin cần lưu:**

  | Thông tin | Ý nghĩa | Bắt buộc? | Ví dụ |
  |---|---|---|---|
  | Họ tên | | Có | Chưa có |
  | Số điện thoại | | Có | Chưa có |
  | Email | | Có | Chưa có |
  | Phòng ban | Một trong 10 phòng ban | Có | Vận hành |
  | Chức vụ | | Có | Chưa có |
  | Quản lý trực tiếp | Trưởng bộ phận, hoặc Quản lý nhóm ở phòng Vận hành | Có | Chưa có |
  | Ngày vào làm | | Có | Chưa có |
  | Brand phụ trách | Nhân viên Vận hành phụ trách 1–2 brand | Chưa có | Chưa có |

- **Ai tạo / ai sửa / ai xem / ai xoá:** Phòng Nhân sự tạo tài khoản. Quản lý trực tiếp giao brand và thêm quyền. Không xoá, chỉ khoá (QT-02). Chỉ phòng Nhân sự được sửa thông tin nhân viên (số điện thoại, phòng ban, chức vụ…); nhân viên và trưởng phòng không tự sửa (chuyên gia xác nhận 2026-12-04). Ví dụ (giả định): nhân viên A đổi số điện thoại thì báo phòng Nhân sự sửa.

## 4. Vòng đời / trạng thái
### Nhân viên
| Từ trạng thái | Sang trạng thái | Khi nào / ai làm | Điều kiện |
|---|---|---|---|
| (chưa có) | Đang làm | Phòng Nhân sự tạo tài khoản | Đủ thông tin bắt buộc (mục 3) |
| Đang làm | Đã nghỉ (tài khoản bị khoá) | Nhân viên nghỉ việc; người khoá: Chưa có | Xem QT-02 |
| Đã nghỉ | Đang làm | Chưa có (có mở lại khi quay lại làm không?) | Chưa có |

- **Nghỉ việc:** brand và việc đang dở của người nghỉ được giao lại cho quản lý trực tiếp và phòng Nhân sự. Tài khoản bị khoá (QT-02).
- **Chuyển phòng:** phòng Nhân sự và quản lý trực tiếp mới cấp quyền mới. Quyền cũ được giữ thêm một thời gian để bàn giao dần (QT-03).

## 5. Quy tắc nghiệp vụ
### QT-01: Tài khoản mới chỉ xem được bảng tin
- **Khi:** phòng Nhân sự tạo tài khoản cho người mới.
- **Nếu:** quản lý trực tiếp chưa thêm quyền nào.
- **Thì:** người đó đăng nhập được nhưng chỉ xem được bảng tin.
- **Ví dụ:** Nhân sự tạo tài khoản cho một nhân viên mới phòng Vận hành. Trước khi Quản lý nhóm giao brand và thêm quyền, người này đăng nhập chỉ thấy bảng tin, không thấy báo cáo bán hàng hay việc của ai.
- **Ngoại lệ:** Chưa có

### QT-02: Nghỉ việc thì khoá tài khoản, không xoá
- **Khi:** nhân viên nghỉ việc.
- **Thì:** tài khoản bị khoá: không đăng nhập được nữa, nhưng vẫn giữ lịch sử những gì người đó đã làm. Brand và việc đang dở được giao lại cho quản lý trực tiếp và phòng Nhân sự.
- **Ví dụ:** một nhân viên Vận hành phụ trách 2 brand nghỉ việc. Tài khoản bị khoá. 2 brand và các việc đang dở chuyển về quản lý trực tiếp và Nhân sự. Các việc người đó làm trước đây vẫn hiện tên người đó.
- **Ngoại lệ:** Chưa có

### QT-03: Chuyển phòng thì giữ quyền cũ 30 ngày
- **Khi:** nhân viên chuyển sang phòng khác.
- **Thì:** phòng Nhân sự và quản lý trực tiếp mới cấp quyền mới. Quyền ở phòng cũ được giữ 30 ngày để bàn giao dần. Quản lý cũ hoặc phòng Nhân sự có thể tắt quyền cũ sớm hoặc mở lại.
- **Hết hạn:** hết 30 ngày thì hệ thống tự tắt quyền cũ.
- **Tính từ:** ngày chuyển phòng có hiệu lực, tức ngày phòng Nhân sự đổi phòng cho người đó trên hệ thống (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Gia hạn:** phòng Nhân sự hoặc quản lý cũ được gia hạn, mỗi lần thêm 15 ngày (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ:** một nhân viên chuyển từ Vận hành sang Marketing ngày 01/12. Họ vẫn dùng quyền Vận hành tới khoảng 31/12, rồi hệ thống tự tắt. Nếu bàn giao xong sớm, Quản lý nhóm cũ tắt quyền luôn. Nếu chưa xong, Nhân sự gia hạn thêm 15 ngày, tới khoảng 15/01.
- **Ngoại lệ:** Chưa có.

### QT-04: Ai cũng xem được báo cáo bán hàng của mọi brand
- **Khi:** một nhân viên mở báo cáo bán hàng.
- **Thì:** người đó xem được số liệu bán hàng của mọi brand, không giới hạn theo brand mình phụ trách hay phòng mình. Các vai trò chỉ khác nhau ở quyền sửa và duyệt.
- **Ví dụ:** một nhân viên Chăm sóc khách hàng (không phụ trách brand nào) vẫn xem được doanh số hôm qua của brand Anker trên Shopee.
- **Ngoại lệ:** vẫn áp dụng QT-01: tài khoản mới chưa được thêm quyền thì chỉ xem bảng tin. Lương và thu chi có giới hạn riêng (QT-05, QT-06). Trợ lý AI chỉ trả lời doanh số brand người hỏi phụ trách (vùng Trợ lý AI QT-05, chuyên gia chốt 2026-12-04, OQ-008).

### QT-05: Lương được bảo mật
- **Để sau (chuyên gia, 2026-12-04, OQ-010):** bản đầu chưa đưa lương/phiếu lương vào hệ thống; khi hệ thống chạy ổn mới thêm. Quy tắc dưới đây áp dụng khi thêm.
- **Được xem:** nhân viên xem lương của chính mình. Kế toán, phòng Nhân sự, Ban Giám đốc xem lương của tất cả mọi người.
- **Không được xem:** trưởng bộ phận không xem lương người trong phòng. Nhân viên không xem lương người khác.
- **Ví dụ:** trưởng phòng Marketing không xem được lương nhân viên Marketing. Nhân viên đó xem được lương mình. Kế toán xem được lương của cả hai người.

### QT-06: Thu chi, tạm ứng chỉ người liên quan được xem
- **Thì:** thông tin thu chi và tạm ứng chỉ những người sau xem được: Kế toán, người liên quan, quản lý, Ban Giám đốc.
- **Ví dụ:** một nhân viên Marketing xin tạm ứng tiền đi quay. Người đó, quản lý của họ, Kế toán và Ban Giám đốc xem được khoản tạm ứng này. Nhân viên phòng khác không xem được.
- **Để sau:** "người liên quan" và "quản lý" gồm ai: chuyên gia gác lại, vì thuộc nghiệp vụ kế toán, sẽ làm khi phát triển phần kế toán (2026-12-04).

### QT-07: Ai được sửa dữ liệu
- **Thì:**
  - Ban Giám đốc sửa được mọi dữ liệu, trừ dữ liệu đồng bộ.
  - Trưởng bộ phận chỉ sửa được dữ liệu trong phòng mình.
  - Nhân viên thường chỉ sửa được thứ mình tạo, khi chưa được duyệt (QT-08).
  - Dữ liệu đồng bộ quan trọng (lấy tự động từ sàn và các nguồn bên ngoài) chỉ Dev và CEO sửa được. CEO sửa thì phải ghi lý do sửa; hệ thống lưu lại ai sửa gì, và báo cho Dev. Các thành viên Ban Giám đốc khác không sửa được.
  - Dữ liệu đồng bộ gồm **mọi số liệu hệ thống tự lấy về** từ sàn và nguồn bên ngoài (đơn hàng, doanh số, chi phí quảng cáo, tồn kho trên sàn, chỉ số video…) (chuyên gia chốt 2026-12-04).
  - Trưởng phòng có thể được cấp quyền sửa một số loại dữ liệu đồng bộ, ví dụ chỉ số video. Chỉ CEO cấp quyền này. Trưởng phòng sửa thì giống CEO: phải ghi lý do; hệ thống lưu lại ai sửa gì và báo cho Dev (chuyên gia chốt 2026-12-04).
  - Ngoại lệ: khi đồng bộ bị lỗi, quản lý được nhập file Excel tải từ sàn để bù số liệu (xem `contexts/marketplace-data/README.md`, QT-02).
- **Ví dụ:** trưởng phòng Marketing sửa được kế hoạch đăng bài của phòng Marketing nhưng không sửa được phiếu nhập kho của phòng Kho. Số đơn hàng đồng bộ từ Shopee bị sai: Dev sửa được; CEO sửa được, phải ghi lý do, hệ thống lưu lại và báo cho Dev; CFO không sửa được. Lượt xem video TikTok bị sai: trưởng phòng Video đã được CEO cấp quyền sửa chỉ số video thì sửa được, phải ghi lý do, Dev nhận báo; trưởng phòng chưa được cấp thì không.

### QT-08: Nhân viên chỉ sửa được thứ mình tạo, khi chưa duyệt
- **Khi:** nhân viên muốn sửa một việc, bài viết, đơn…
- **Nếu:** chính người đó tạo ra, và chưa được duyệt.
- **Thì:** được sửa. Ngược lại thì không được sửa.
- **Ví dụ:** một nhân viên Marketing viết bài, gửi duyệt nhưng trưởng phòng chưa duyệt: người viết vẫn sửa được. Khi trưởng phòng đã duyệt thì người viết không sửa được nữa. Nhân viên đó cũng không sửa được bài của đồng nghiệp.
- **Ngoại lệ:** Chưa có. Bị trả về thì xem QT-03 vùng Duyệt dùng chung.

### QT-09: Nhân viên cũ quay lại làm thì mở lại tài khoản cũ
- **Khi:** người đã nghỉ việc (tài khoản bị khoá, QT-02) quay lại làm.
- **Thì:** phòng Nhân sự mở lại tài khoản cũ, không tạo tài khoản mới. Lịch sử công việc cũ vẫn giữ và người đó xem được. Quyền cấp lại từ đầu như người mới (QT-01) (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** nhân viên A phòng Vận hành nghỉ tháng 03, quay lại tháng 09 vào phòng Marketing. Nhân sự mở lại tài khoản A; A thấy lại các việc cũ đã làm, nhưng ban đầu chỉ xem được bảng tin cho tới khi quản lý Marketing cấp quyền.

### QT-10: Quyền chia theo vùng quyền, làm rộng, không chi tiết quá
- **Thì:** mỗi nhóm dữ liệu có một **vùng quyền** riêng, trong đó có vài quyền. Quyền làm rộng theo vai trò một chút, tránh chia quá hẹp, quá chi tiết. Trong phòng ban: quản lý trực tiếp bật/tắt quyền linh hoạt cho nhân viên của mình. Chia quyền cho người phòng khác: chỉ Ban Giám đốc và phòng Nhân sự làm được, bằng một danh sách tích chọn các quyền được chia sẻ; trưởng phòng không tự chia quyền phòng mình sang phòng khác (chuyên gia chốt 2026-12-04, OQ-011) (chuyên gia chốt 2026-12-04, trả lời câu hỏi dev).
- **Danh sách vùng quyền và quyền cụ thể:** dev đề xuất theo các vùng nghiệp vụ; con số, tên quyền làm thành cấu hình sửa được.
- **Ví dụ (giả định):** vùng quyền Kho vận có các quyền: xem tồn kho, nhập tồn kho. Trưởng phòng Kho bật "nhập tồn kho" cho một nhân viên Kho. Nhân viên Vận hành phụ trách Anker cần "xem tồn kho": trưởng phòng Kho không tự cấp được, phải nhờ Ban Giám đốc hoặc Nhân sự tích chọn; nhân viên đó không có quyền "nhập tồn kho".

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Tài khoản mới (chưa được thêm quyền) | Xem bảng tin (QT-01) | Mọi thứ khác |
| Mọi nhân viên (đã được thêm quyền) | Xem báo cáo bán hàng của mọi brand; sửa thứ mình tạo khi chưa duyệt (QT-08); xem lương của mình | Xem lương người khác (QT-05); xem thu chi không liên quan tới mình (QT-06) |
| Quản lý trực tiếp | Giao brand, thêm quyền cho nhân viên của mình; tắt, mở lại, gia hạn quyền | Chưa có |
| Trưởng bộ phận | Sửa dữ liệu trong phòng mình | Sửa dữ liệu phòng khác; xem lương |
| Phòng Nhân sự | Tạo tài khoản nhân viên; sửa thông tin nhân viên (chỉ Nhân sự được sửa); cấp, xoá, gia hạn quyền; xem lương mọi người | Chưa có |
| Kế toán | Xem thu chi, tạm ứng; xem lương mọi người | Chưa có |
| Ban Giám đốc | Sửa mọi dữ liệu (trừ dữ liệu đồng bộ); xem thu chi, tạm ứng; xem lương mọi người | Sửa dữ liệu đồng bộ (trừ CEO) |
| CEO | Như Ban Giám đốc; thêm: sửa dữ liệu đồng bộ (phải ghi lý do, hệ thống báo Dev) | Chưa có |
| Dev (người phụ trách triển khai) | Sửa dữ liệu đồng bộ quan trọng | Chưa có |

## 7. Thông báo
| Khi nào | Ai nhận |
|---|---|
| CEO hoặc trưởng phòng được cấp quyền sửa dữ liệu đồng bộ (QT-07) | Dev |
| Có người mới được tạo tài khoản | Phòng Nhân sự và quản lý |
| Quyền cũ sắp hết hạn 30 ngày (QT-03) | Phòng Nhân sự và quản lý |
| Tài khoản bị khoá (QT-02) | Phòng Nhân sự và quản lý |

"Quản lý" ở đây: cả quản lý cũ và quản lý mới khi chuyển phòng; báo trước 3 ngày khi quyền cũ hết hạn (agent đề xuất, chuyên gia đồng ý 2026-12-04).

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Duyệt dùng chung (`approval`) | Sau khi được duyệt thì người tạo không sửa được nữa (QT-08) | Bài viết đã duyệt |
| Trợ lý AI (`ai-assistant`) | Trợ lý AI chỉ trả lời dữ liệu đúng quyền của người hỏi (F-22) | Nhân viên hỏi AI về lương người khác thì không được trả lời (QT-05) |
| Nhân sự & đào tạo (`hr`) | Phòng Nhân sự tạo tài khoản, xem lương | |
| Thu chi (`finance`) | Giới hạn người xem thu chi, tạm ứng (QT-06) | |
| Dữ liệu sàn (`marketplace-data`) | Dữ liệu đồng bộ chỉ Dev và CEO sửa được (QT-07) | |

## 9. Số liệu và báo cáo
Chỉ quản lý trở lên và phòng Nhân sự được xem:
- Danh sách nhân viên theo phòng ban.
- Ai đang phụ trách brand nào; brand nào chưa có người phụ trách.
- Ai đang có quyền gì; ai sắp hết hạn quyền cũ.
- Lịch sử cấp quyền, xoá quyền, khoá tài khoản.

## 10. Câu hỏi chưa trả lời
- [x] Video team thuộc phòng nào? → Phòng riêng, có trưởng phòng Video riêng (OQ-005, 2026-12-04)
- [x] QT-03: tính 30 ngày từ ngày nào; mỗi lần gia hạn bao lâu. → Từ ngày Nhân sự đổi phòng trên hệ thống; mỗi lần gia hạn 15 ngày, do Nhân sự hoặc quản lý cũ.
- [ ] QT-06: "người liên quan" và "quản lý" gồm ai. → Để sau, làm cùng phần kế toán (chuyên gia quyết 2026-12-04).
- [x] QT-07: "dữ liệu đồng bộ quan trọng" gồm những gì. → Mọi số liệu tự lấy về; trưởng phòng có thể được cấp quyền sửa một số loại, ví dụ chỉ số video.
- [x] QT-07: ai cấp quyền sửa dữ liệu đồng bộ cho trưởng phòng; trưởng phòng sửa có phải ghi lý do, báo Dev không. → Chỉ CEO cấp; sửa phải ghi lý do, báo Dev.
- [x] Ai sửa thông tin nhân viên? → Chỉ phòng Nhân sự (mục 3).
- [x] Nhân viên nghỉ rồi quay lại làm thì mở lại tài khoản cũ không? → Mở lại tài khoản cũ, quyền cấp lại từ đầu (QT-09).
