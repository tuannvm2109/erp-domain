# Hướng dẫn cho agent

Đây là repo kiến thức nghiệp vụ của một hệ thống ERP vận hành nội bộ (công việc, duyệt, marketing, chấm công, thu chi, kho vận, KPI...).

## Thứ tự đọc
1. `domain/glossary.md`: thuật ngữ và tên dùng trong code.
2. `domain/README.md`: danh sách vùng nghiệp vụ và trạng thái của từng vùng.
3. `domain/contexts/<vung>/README.md`: chi tiết vùng đang làm.
4. `domain/decisions/`: các quyết định đã chốt.

## Quy tắc bắt buộc
- **Không tự đoán nghiệp vụ.** Gặp chỗ tài liệu không nói rõ: dừng lại, ghi câu hỏi vào `domain/open-questions.md` theo đúng định dạng trong file, và báo cho người dùng.
- **Dùng đúng tên trong glossary.** Không đặt tên mới cho khái niệm đã có. Khái niệm chưa có trong glossary → ghi vào open-questions, không tự định nghĩa.
- **Không sửa nội dung nghiệp vụ** trong `domain/` trừ khi người dùng yêu cầu rõ. Chỉ được thêm câu hỏi vào `open-questions.md`.
- Vùng có trạng thái `Nháp` có thể còn sai. Chỉ coi vùng `Đã chốt` là đáng tin.
- Quy tắc nghiệp vụ (QT-xx) là nguồn cho test: mỗi ví dụ trong quy tắc nên thành ít nhất một test case.
