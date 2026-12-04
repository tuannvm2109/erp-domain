# Marketing & nội dung

> Trạng thái: Nháp (đã đủ các bước; phần quy trình từ bước 4 do agent đề xuất, chuyên gia đồng ý 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Quản lý việc làm ấn phẩm truyền thông (bài viết, video…): các phòng gửi yêu cầu (brief) cho team Video, team Video lên ý tưởng và làm, rồi duyệt, đăng. Tính năng: F-16 (viết, duyệt, đăng bài, order media, lịch quay). Mức ưu tiên: Phải có, nhưng chưa ưu tiên cao; chỉ cần nghiệp vụ cơ bản trước.

Tổ chức (theo lời chuyên gia): team Video hiện quản lý luôn các bạn Content (viết bài).

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Brief (order media) | `Brief` | Yêu cầu một phòng gửi cho team Video để làm ấn phẩm truyền thông; team Video lên ý tưởng từ brief. "Order media" là cùng một thứ | Chưa có | Việc (`Task`) |

## 3. Đối tượng
### Brief (`Brief`)
- **Là gì:** yêu cầu làm ấn phẩm truyền thông, gửi cho team Video.
- **Ai tạo:** bất kỳ phòng nào cần ấn phẩm (gửi chéo giữa các phòng).
- **Thông tin cần lưu:** ghi đơn giản trong một đoạn chữ: brand, loại ấn phẩm, ý tưởng, mục đích, hạn cần. Người nhận brief tự mô tả chi tiết thêm.
- **Ví dụ (giả định):** "Anker – video ngắn 30 giây – khoe sạc nhanh 65W, so với sạc thường – dùng chạy ads TikTok Sale 12.12 – cần trước 08/12."
- **Ai xem:** người gửi brief, team Video, trưởng phòng của người gửi. **Ai huỷ:** người gửi brief hoặc Trưởng phòng Video (QT-03). **Sửa / xoá:** Chưa có.

## 4. Vòng đời / trạng thái
### Brief
Bước 1–3 theo lời chuyên gia; phần còn lại do agent đề xuất, chuyên gia đồng ý ("ok, hợp lý").

| Từ trạng thái | Sang trạng thái | Khi nào / ai làm | Điều kiện |
|---|---|---|---|
| (mới) | Mới gửi | Phòng cần ấn phẩm gửi brief | |
| Mới gửi | Đang lên ý tưởng | Team Video nhận brief | |
| Đang lên ý tưởng | Chờ đồng ý ý tưởng | Team Video gửi ý tưởng | |
| Chờ đồng ý ý tưởng | Đang làm | Người gửi brief đồng ý | |
| Chờ đồng ý ý tưởng | Đang lên ý tưởng | Người gửi brief không đồng ý, ghi góp ý | Không giới hạn số lần |
| Đang làm | Chờ duyệt | Team Video nộp bản cuối | |
| Chờ duyệt | Hoàn thành | Trưởng phòng Video duyệt (ấn phẩm quan trọng thêm trưởng phòng Content và/hoặc CEO) | Team Video dán link Google Drive |
| Chờ duyệt | Đang làm | Người duyệt từ chối, ghi góp ý | |
| Bất kỳ (trước Hoàn thành) | Huỷ | Người gửi brief hoặc Trưởng phòng Video | |
| Bất kỳ (trước Hoàn thành) | Đang trễ hạn | Hệ thống tự chuyển | Quá hạn cần |

Sau Hoàn thành: người gửi brief tự đăng hoặc chạy ads.

## 5. Quy tắc nghiệp vụ
### QT-01: Phòng nào cần ấn phẩm thì gửi brief cho team Video
- **Thì:** phòng cần ấn phẩm truyền thông gửi brief (yêu cầu) cho team Video. Team Video lên ý tưởng cho yêu cầu đó rồi làm. Các phòng gửi brief chéo cho nhau được. Team Thiết kế nhận brief (banner, ảnh) theo cùng quy trình (agent đề xuất, chuyên gia đồng ý 2026-12-04). Ví dụ (giả định): phòng Vận hành gửi brief banner Anker Sale 12.12 cho team Thiết kế; Thiết kế lên ý tưởng, người gửi đồng ý, rồi làm.
- **Ví dụ (giả định):** nhân viên Vận hành phụ trách Anker cần video sạc nhanh cho Sale 12.12 → gửi brief cho team Video; team Video lên ý tưởng, quay, dựng.
- **Nhận brief:** team Video và team Thiết kế (banner, ảnh), cùng quy trình (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-02: Không đồng ý ý tưởng hoặc bản cuối thì trả lại kèm góp ý
- **Thì:** người gửi brief không đồng ý ý tưởng → trả lại team Video làm lại ý tưởng, kèm góp ý, không giới hạn số lần. Người duyệt từ chối bản cuối → trả lại bước Đang làm kèm góp ý.
- **Ví dụ (giả định):** ngày 02/12 team Video gửi ý tưởng video Anker "unbox sạc 65W"; nhân viên Vận hành góp ý "cần so sánh với sạc thường" → team Video làm lại, 03/12 gửi ý tưởng mới, được đồng ý.

### QT-03: Duyệt bản cuối, hoàn thành, huỷ, trễ hạn
- **Thì:**
  - Trưởng phòng Video duyệt bản cuối; ấn phẩm quan trọng thêm trưởng phòng Content và/hoặc CEO (vùng Duyệt).
  - Hoàn thành: team Video dán link Google Drive vào brief; link tự lưu vào kho Link ấn phẩm (vùng Tài liệu & biểu mẫu).
  - Người gửi brief tự đăng hoặc chạy ads.
  - Người gửi brief hoặc Trưởng phòng Video huỷ được brief trước khi Hoàn thành.
  - Quá hạn cần mà chưa Hoàn thành → "Đang trễ hạn" (giống vùng Công việc).
- **Ví dụ (giả định):** brief video Anker hạn 08/12. 07/12 Trưởng phòng Video duyệt, team Video dán link Drive → Hoàn thành; link hiện trong kho Link ấn phẩm loại Video, brand Anker. Nhân viên Vận hành dùng video chạy ads TikTok.

### QT-04: Lịch quay
- **Thì:** team Video tự xếp lịch quay cho các brief đang làm. Chi tiết làm sau.
- **Ví dụ:** Chưa có.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Mọi phòng | Gửi brief; đồng ý/không đồng ý ý tưởng; huỷ brief của mình; đăng ấn phẩm | |
| Team Video (gồm Content) | Nhận brief, gửi ý tưởng, làm, nộp bản cuối, dán link; xếp lịch quay | |
| Trưởng phòng Video | Duyệt bản cuối; huỷ brief | |
| Trưởng phòng của người gửi | Xem brief của phòng mình | |

## 7. Thông báo
| Khi nào | Báo ai |
|---|---|
| Có brief mới | Team Video |
| Có ý tưởng chờ đồng ý | Người gửi brief |
| Có bản chờ duyệt | Trưởng phòng Video |
| Brief Hoàn thành | Người gửi brief |

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Duyệt dùng chung (`approval`) | Media do Trưởng phòng Video duyệt; media quan trọng thêm trưởng phòng Content và/hoặc CEO | |
| Tài liệu & biểu mẫu (`documents`) | Ấn phẩm làm xong lưu link Google Drive | |
| Công việc & dự án (`tasks`) | Brief có thể thuộc một dự án (chưa rõ) | |

## 9. Số liệu và báo cáo
Chưa có

## 10. Câu hỏi chưa trả lời
- [x] Brief có phải là "order media" không? → Đúng.
- [x] Brief cần ghi những thông tin gì? → Một đoạn chữ đơn giản: brand, loại ấn phẩm, ý tưởng, mục đích, hạn cần.
- [x] Các bước sau khi gửi brief? → Mục 4 (agent đề xuất, chuyên gia đồng ý).
- [x] Thiết kế có nhận brief (banner, ảnh) theo cùng quy trình không? → Có, cùng quy trình như team Video (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- [x] Viết/đăng bài fanpage (không qua brief) có quy trình riêng không? → Không; giao như việc thường (vùng Công việc), bài viết đi duyệt như bài khác (vùng Duyệt) (agent đề xuất, chuyên gia đồng ý 2026-12-04).
