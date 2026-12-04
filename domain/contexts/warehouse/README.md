# Kho

> Trạng thái: Nháp (mới có bức tranh chung; chi tiết nghiệp vụ kho bổ sung sau theo chuyên gia, 2026-12-04) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-04

## 1. Mục đích
Theo dõi hàng hoá: phiếu nhập, phiếu xuất, đơn mua hàng, trả hàng. Hiện công ty dùng kho thuê ngoài Seven Seas (chuyên gia gọi "7C", "7 biển"), và dùng luôn phần mềm quản lý kho do Seven Seas cung cấp. Team Supply Chain dùng phần mềm đó, nhưng nhiều hạng mục vẫn làm trên file Excel offline rồi gửi cho từng người. Chi tiết nghiệp vụ kho để bổ sung sau.

## 2. Thuật ngữ
| Tiếng Việt | Tên trong code | Định nghĩa | Ví dụ thật | Dễ nhầm với |
|---|---|---|---|---|
| Seven Seas (7C) | `SevenSeas` | Đơn vị kho thuê ngoài, đồng thời cung cấp phần mềm quản lý kho công ty đang dùng | Số tồn kho trên báo cáo lấy từ Seven Seas | |

## 3. Đối tượng
Chưa có (bổ sung sau).

## 4. Vòng đời / trạng thái
Chưa có.

## 5. Quy tắc nghiệp vụ
### QT-01: Số tồn kho lấy từ Seven Seas
- **Khi:** hệ thống cần số tồn kho (báo cáo tồn kho, vùng Dashboard & báo cáo QT-21).
- **Thì:** lấy từ phần mềm của Seven Seas, không nhập lại bằng tay trong hệ thống.
- **Ví dụ (giả định):** Seven Seas ghi brand Anker còn 1.200 sản phẩm; báo cáo tồn kho trên hệ thống hiện 1.200.

## 6. Vai trò và quyền
| Vai trò | Được làm gì | Không được làm gì |
|---|---|---|
| Team Supply Chain | Dùng phần mềm Seven Seas, làm các file Excel kho | Chưa có |
| Nhân viên kho, trưởng phòng, BGĐ | Xem báo cáo tồn kho (theo vùng Dashboard & báo cáo QT-21) | Chưa có |

## 7. Thông báo
Chưa có.

## 8. Liên quan tới vùng khác
| Vùng khác | Liên quan thế nào | Ví dụ |
|---|---|---|
| Dashboard & báo cáo (`reporting`) | Báo cáo tồn kho lấy số từ Seven Seas | QT-21 |
| Kết nối bên ngoài (`integrations`) | Cần nối với phần mềm Seven Seas | Chưa có |

## 9. Số liệu và báo cáo
Báo cáo tồn kho (xem vùng Dashboard & báo cáo).

## 10. Câu hỏi chưa trả lời
- [x] Phiếu nhập/xuất, đơn mua hàng, trả hàng: làm trên phần mềm Seven Seas hay trên hệ thống mới? (bổ sung sau) → Giai đoạn đầu vẫn làm trên Seven Seas; hệ thống mới chỉ lấy số tồn kho để làm báo cáo (QT-01) (agent đề xuất, chuyên gia đồng ý 2026-12-04).
- [ ] Những hạng mục nào Supply Chain đang làm bằng Excel offline, có cần đưa vào hệ thống không? → Để sau, khi hỏi kỹ team Supply Chain (agent đề xuất, chuyên gia đồng ý 2026-12-04).
