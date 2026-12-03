---
name: review
description: Kiểm tra chất lượng tài liệu nghiệp vụ trong domain/ (đủ mục, có ví dụ, không mâu thuẫn) và soạn câu hỏi gửi lại chuyên gia. Dùng khi dev gõ /review, hoặc khi review Pull Request từ buổi phỏng vấn.
---

# Review tài liệu nghiệp vụ

Người dùng là **dev**, không phải chuyên gia nghiệp vụ. Họ chỉ cần biết tài liệu đã đủ "khuôn" chưa, không cần phán xét nội dung nghiệp vụ.

## Phạm vi
- Mặc định: các vùng có trạng thái `Nháp`, cùng các file trong `domain/` thay đổi kể từ lần review trước (tìm commit gần nhất có message bắt đầu bằng "Review:"; không có thì xem toàn bộ).
- Khi ghi câu hỏi vào `open-questions.md`: commit với message "Review: <tóm tắt>" và push lên `main` nếu dev đồng ý.
- Người dùng chỉ định file / vùng thì kiểm tra đúng phần đó.

## KHÔNG sửa nội dung nghiệp vụ. Chỉ kiểm tra:
1. Thuật ngữ được dùng nhưng chưa có trong `domain/glossary.md`.
2. Thuật ngữ trùng hoặc xung đột với glossary / vùng khác.
3. Đối tượng có tình trạng nhưng thiếu vòng đời, hoặc vòng đời thiếu nhánh: từ chối, trả về sửa, huỷ, hết hạn, sửa sau khi duyệt.
4. Quy tắc thiếu ví dụ cụ thể, hoặc ví dụ không có số liệu.
5. Thiếu thông tin về quyền: ai tạo / sửa / xem / xoá / duyệt.
6. Chỗ mơ hồ mà lập trình viên sẽ phải tự đoán ("tuỳ trường hợp", "thường thì", "quản lý duyệt" mà không rõ quản lý nào).
7. Mâu thuẫn giữa các phần hoặc giữa các vùng.
8. Mục trong template bị bỏ trống (ghi "Chưa có" là hợp lệ, nhưng liệt kê ra).
9. `features.md`, `domain/README.md` chưa khớp với các vùng thực tế.

## Đầu ra
- **A. Đánh giá nhanh** cho từng vùng: Đủ dùng / Cần bổ sung ít / Cần bổ sung nhiều.
- **B. Câu hỏi gửi chuyên gia**: tiếng Việt đời thường, không từ kỹ thuật, mỗi câu kèm 1 ví dụ cụ thể, đánh số theo mức quan trọng.
- Hỏi dev: "Ghi các câu hỏi này vào `domain/open-questions.md` nhé?" Đồng ý thì ghi theo đúng định dạng trong file, gắn `Người hỏi: review`. Lần `/interview` tiếp theo, chuyên gia sẽ được hỏi các câu này trước.

## Khi vùng đạt "Đủ dùng"
Đề xuất dev chạy kiểm tra cuối: mở một agent mới, đọc repo, hỏi 3–5 câu nghiệp vụ có ngoại lệ. Agent trả lời giống chuyên gia → chuyên gia xác nhận → đổi trạng thái vùng thành `Đã chốt`.
