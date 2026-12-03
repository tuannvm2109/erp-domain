# ERP Domain Knowledge

Repo này là **nguồn sự thật duy nhất về nghiệp vụ** của hệ thống vận hành nội bộ.
Chưa có code. Mọi tài liệu ở đây do chuyên gia nghiệp vụ cung cấp (qua Domain Interviewer) và là đầu vào cho agent lập trình sau này.

## Cấu trúc

```
AGENTS.md                  ← agent đọc file này đầu tiên
CLAUDE.md                  ← trỏ sang AGENTS.md
domain/
  README.md                ← mục lục các vùng nghiệp vụ + trạng thái
  glossary.md              ← từ điển thuật ngữ dùng chung
  open-questions.md        ← câu hỏi chưa trả lời (từ review hoặc từ lúc code)
  contexts/
    _template.md           ← khuôn cho mỗi vùng nghiệp vụ
    leave-requests/        ← vùng chạy thử: Đơn từ
  decisions/               ← ghi lại các quyết định quan trọng
tools/
  interviewer-instructions.md   ← dán vào Claude Project cho chuyên gia
  review-checklist.md           ← prompt kiểm tra output
```

## Quy trình

| Bước | Ai | Làm gì |
|---|---|---|
| 1 | Chuyên gia | Nói chuyện với **Domain Interviewer** (Claude Project) về một vùng nghiệp vụ |
| 2 | Interviewer | Xuất tài liệu markdown theo `domain/contexts/_template.md` |
| 3 | Dev | Chạy `tools/review-checklist.md` lên tài liệu, gửi danh sách câu hỏi lại cho chuyên gia |
| 4 | Chuyên gia | Trả lời trong Project, xuất lại tài liệu |
| 5 | Dev | Lưu vào `domain/contexts/<ten-vung>/README.md`, gom thuật ngữ vào `glossary.md`, cập nhật mục lục, commit |

Dev chỉ kiểm tra **khuôn** (đủ mục, có ví dụ, không mâu thuẫn), không cần phán xét **nội dung** nghiệp vụ.

## Cài đặt Domain Interviewer (một lần)

1. Trên claude.ai, tạo Project tên **Domain Interviewer**.
2. Dán nội dung `tools/interviewer-instructions.md` vào phần instructions của Project.
3. Upload `domain/contexts/_template.md` và `domain/glossary.md` vào phần kiến thức của Project.
4. Gửi Project cho chuyên gia.

Mỗi khi `glossary.md` thay đổi, upload lại vào Project để Interviewer dùng đúng thuật ngữ đã chốt.

## Khi nào một vùng nghiệp vụ được coi là "đủ dùng"

Mở một agent mới, cho đọc repo, hỏi 3–5 câu nghiệp vụ có ngoại lệ (VD: "Nhân viên hết phép mà vẫn tạo đơn nghỉ thì sao?").
Nếu agent trả lời giống chuyên gia → đánh dấu vùng đó là `Đã chốt` trong `domain/README.md`.
