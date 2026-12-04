# Tài liệu & biểu mẫu

> Trạng thái: Nháp (đã đủ các bước; đã gửi tóm tắt 2026-12-04, chuyên gia không sửa và chuyển vùng) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Giúp tìm nhanh ấn phẩm truyền thông, video… theo từng loại tài liệu (F-31), và tạo nhanh văn bản lặp đi lặp lại theo biểu mẫu có sẵn (F-32).

Hiện tại (theo lời chuyên gia):
- Ấn phẩm, video lưu trong Google Drive của công ty.
- Biểu mẫu do nhân viên Vận hành hoặc người phụ trách chiến dịch soạn.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Link ấn phẩm | `AssetLink` | Đường link tới file ấn phẩm/video trên Google Drive công ty, kèm loại và thông tin mô tả | Chưa có | File gốc (nằm trên Google Drive) |

## 3. Đối tượng
### Link ấn phẩm (`AssetLink`)
- **Là gì:** một đường link tới ấn phẩm trên Google Drive công ty.
- **Thông tin cần lưu:**

  | Thông tin | Ý nghĩa | Bắt buộc? | Ví dụ |
  |---|---|---|---|
  | Link | Đường link Google Drive | Có | Chưa có |
  | Loại | Video, Ảnh sản phẩm, Banner, Bài viết, Livestream | Có | Video |
  | Brand | Brand của ấn phẩm | Có | Anker |
  | Chiến dịch | Chiến dịch dùng ấn phẩm | Không | Sale 12.12 |
  | Ngày làm | | Không | 01/12/2026 |
  | Người làm | | Không | Chưa có |
  | Người thêm (`addedBy`) | Hệ thống tự ghi ai thêm link | Tự động | Chưa có |

- **Ai tạo / ai sửa / ai xem / ai xoá:** team Video, team Thiết kế và các trưởng bộ phận thêm link; mọi người trong công ty xem được. Ai thêm được thì cũng sửa, xoá được (kể cả link do người khác thêm).

## 4. Vòng đời / trạng thái
Chưa có

## 5. Quy tắc nghiệp vụ
### QT-01: File gốc để trên Google Drive, hệ thống chỉ lưu link
- **Thì:** mọi file lưu trữ thô (video, ảnh, ấn phẩm…) để trên Google Drive của công ty. Hệ thống chỉ lưu đường link, sắp theo loại tài liệu.
- **Ví dụ (giả định):** team Video quay xong video Anker sạc nhanh, để file trên Google Drive, rồi dán link vào hệ thống, chọn loại "Video". Nhân viên Vận hành tìm "Anker" + "Video" là thấy.
- **Bắt buộc khi thêm link:** link, loại, brand. Chiến dịch, ngày làm, người làm không bắt buộc. Hệ thống tự ghi người thêm (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-03: Lưu lại ai sửa, xoá link
- **Thì:** mỗi lần sửa hoặc xoá link ấn phẩm, hệ thống lưu lại ai làm, làm gì, lúc nào (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- **Ví dụ (giả định):** trưởng phòng Thiết kế xoá link banner Anker Sale 12.12 do team Video thêm, lúc 10:20 ngày 04/12. Lịch sử ghi "trưởng phòng Thiết kế, xoá link banner Anker Sale 12.12, 04/12 10:20".

### QT-02: Biểu mẫu làm sau
- **Thì:** văn bản theo biểu mẫu do nhân viên Vận hành hoặc người phụ trách chiến dịch soạn. Chi tiết từng biểu mẫu điều chỉnh sau. Có thể làm một phần tạo biểu mẫu (người dùng tự tạo mẫu) ở giai đoạn sau.
- **Ví dụ:** Chưa có.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Team Video, team Thiết kế, trưởng các bộ phận | Thêm, sửa, xoá link ấn phẩm | |
| Mọi người trong công ty | Xem mọi link ấn phẩm | Thêm link (trừ các nhóm trên) |
| Nhân viên Vận hành, người phụ trách chiến dịch | Soạn văn bản theo biểu mẫu (QT-02) | |

## 7. Thông báo
Chưa có

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Kết nối bên ngoài (`integrations`) | File gốc nằm trên Google Drive công ty | |

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [x] Ấn phẩm chia theo loại nào, ghi kèm gì? → Video, Ảnh sản phẩm, Banner, Bài viết, Livestream; brand, chiến dịch, ngày làm, người làm.
- [x] Ai thêm, ai xem? → Team Video, Thiết kế, trưởng bộ phận thêm; cả công ty xem.
- [x] Ai được sửa, xoá link? → Ai thêm được thì sửa, xoá được.
- [x] Thông tin nào bắt buộc khi thêm link? → Link, loại, brand (QT-01).
- [x] Sửa/xoá link của người khác: có cần lưu lại ai đã sửa/xoá không? → Có (QT-03).
- [ ] Danh sách biểu mẫu cần có (làm sau).
