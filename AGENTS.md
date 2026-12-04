# Hướng dẫn cho agent

Đây là repo kiến thức nghiệp vụ của một hệ thống ERP vận hành nội bộ. Hiện chưa có code.

## Thứ tự đọc
1. `domain/overview.md`: hệ thống để làm gì, ai dùng.
2. `domain/glossary.md`: thuật ngữ và tên dùng trong code.
3. `domain/README.md`: các vùng nghiệp vụ và trạng thái.
4. `domain/features.md`: danh sách tính năng, tiến độ.
5. `domain/contexts/<vung>/README.md`: chi tiết vùng đang làm.
6. `domain/decisions/`: các quyết định đã chốt.

`design/` là thiết kế kỹ thuật (kiến trúc, mô hình dữ liệu, phân quyền, bộ máy duyệt, schema PostgreSQL chạy được). Khi lập trình: đọc `design/README.md` trước; mô hình dữ liệu phải khớp `design/schema/`. Nghiệp vụ trong `domain/` thay đổi thì cập nhật `design/` theo. Chế độ Phỏng vấn không đọc, không sửa thư mục này.

`dev-research/` là ghi chú kỹ thuật của dev về API bên ngoài (Shopee, TikTok, Zalo, MISA…). Dùng khi thiết kế / lập trình. **Không phải nghiệp vụ**: chế độ Phỏng vấn không đọc, không sửa thư mục này, và không dùng nó để gợi ý câu trả lời cho chuyên gia.

## Ba chế độ làm việc

| Chế độ | Kích hoạt | Ai dùng | Được ghi vào `domain/`? |
|---|---|---|---|
| Phỏng vấn | `/interview` | Chuyên gia nghiệp vụ | Có, theo `.claude/skills/interview/SKILL.md` |
| Review | `/review` | Dev | Chỉ `open-questions.md` |
| Mặc định (hỏi đáp, lập trình…) | còn lại | Dev, agent lập trình | Chỉ `open-questions.md` |

## Quy tắc bắt buộc (ngoài chế độ Phỏng vấn)
- **Không tự đoán nghiệp vụ.** Gặp chỗ tài liệu không nói rõ: dừng lại, ghi câu hỏi vào `domain/open-questions.md` theo đúng định dạng trong file, và báo cho người dùng.
- **Dùng đúng tên trong glossary.** Không đặt tên mới cho khái niệm đã có. Khái niệm chưa có trong glossary → ghi vào open-questions, không tự định nghĩa.
- **Không sửa nội dung nghiệp vụ** trong `domain/` trừ khi người dùng yêu cầu rõ.
- Vùng có trạng thái `Nháp` có thể còn sai. Chỉ coi vùng `Đã chốt` là đáng tin.
- Quy tắc nghiệp vụ (QT-xx) là nguồn cho test: mỗi ví dụ trong quy tắc nên thành ít nhất một test case.

## Git
- Chế độ Phỏng vấn: commit và push thẳng lên `main` (theo skill `interview`). Dev review sau theo lịch sử commit.
- Các chế độ khác: chỉ commit/push khi người dùng yêu cầu.
- Không bao giờ force push, không viết lại lịch sử của `main`.
