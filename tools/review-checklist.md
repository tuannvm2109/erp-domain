# Prompt kiểm tra tài liệu nghiệp vụ

Dùng khi nhận tài liệu từ chuyên gia. Mở một chat mới với agent (hoặc chạy trong repo này), dán prompt dưới đây kèm tài liệu.

---

```
Dưới đây là tài liệu nghiệp vụ của một vùng trong hệ thống ERP.
Nếu có quyền đọc repo, đọc thêm domain/glossary.md và các vùng đã có trong domain/contexts/.

KHÔNG sửa nội dung. Chỉ kiểm tra và liệt kê:

1. Thuật ngữ được dùng nhưng chưa định nghĩa (trong tài liệu hoặc glossary).
2. Thuật ngữ trùng hoặc xung đột với glossary / vùng khác.
3. Đối tượng có trạng thái nhưng thiếu vòng đời, hoặc vòng đời thiếu nhánh: từ chối, trả về sửa, huỷ, hết hạn, sửa sau khi duyệt.
4. Quy tắc thiếu ví dụ cụ thể, hoặc ví dụ không có số liệu.
5. Thiếu thông tin về quyền: ai tạo / sửa / xem / xoá / duyệt.
6. Chỗ mơ hồ mà lập trình viên sẽ phải tự đoán (VD: "tuỳ trường hợp", "thường thì", "quản lý duyệt" mà không rõ quản lý nào).
7. Mâu thuẫn giữa các phần.
8. Mục trong template bị bỏ trống.

ĐẦU RA
- Phần A: Đánh giá nhanh: Đủ dùng / Cần bổ sung ít / Cần bổ sung nhiều.
- Phần B: Danh sách câu hỏi gửi lại chuyên gia, bằng tiếng Việt đời thường, không dùng từ kỹ thuật,
  mỗi câu kèm 1 ví dụ cụ thể để họ dễ trả lời. Đánh số, sắp xếp theo mức quan trọng.
```

---

## Sau khi tài liệu đạt "Đủ dùng"

1. Lưu vào `domain/contexts/<ten-vung>/README.md`, đổi trạng thái thành `Đang review`.
2. Chuyển thuật ngữ mục 2 sang `domain/glossary.md`.
3. Cập nhật trạng thái trong `domain/README.md`.
4. Test: mở agent mới, hỏi 3–5 câu có ngoại lệ. Agent trả lời giống chuyên gia → đổi thành `Đã chốt`.
5. Commit.
