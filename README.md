# ERP Domain Knowledge

Repo này là **nguồn sự thật duy nhất về nghiệp vụ** của hệ thống vận hành nội bộ.
Chưa có code. Tài liệu được xây bằng cách chuyên gia nghiệp vụ trò chuyện với một agent phỏng vấn; agent ghi thẳng vào repo. Đây là đầu vào cho agent lập trình sau này.

## Cấu trúc

```
AGENTS.md / CLAUDE.md          ← luật cho agent
.claude/skills/
  interview/SKILL.md           ← /interview: agent phỏng vấn chuyên gia
  review/SKILL.md              ← /review: dev kiểm tra chất lượng tài liệu
domain/
  overview.md                  ← tổng quan hệ thống (Giai đoạn 1)
  features.md                  ← danh sách tính năng + tiến độ + nhật ký (Giai đoạn 2)
  README.md                    ← mục lục các vùng nghiệp vụ
  glossary.md                  ← từ điển thuật ngữ
  open-questions.md            ← câu hỏi chưa trả lời
  contexts/
    _template.md               ← khuôn cho mỗi vùng
    <vung>/README.md           ← chi tiết từng vùng (Giai đoạn 3)
  decisions/                   ← các quyết định quan trọng
```

## Dành cho chuyên gia nghiệp vụ

**Cài đặt một lần**
1. Clone repo, mở bằng VS Code (hoặc IDE khác có Claude Code).
2. Cài extension **Claude Code** và đăng nhập tài khoản Claude của anh/chị.

**Mỗi buổi phỏng vấn**
1. Mở Claude Code trong thư mục repo, gõ `/interview`. Agent tự lấy bản mới nhất từ GitHub.
2. Trả lời câu hỏi. Agent tự dẫn dắt, tự nhớ lần trước đã tới đâu, tự ghi vào file.
3. Khi muốn dừng, nói "dừng ở đây". Agent lưu tiến độ và tự đẩy lên GitHub.

Lỡ tắt ngang giữa chừng cũng không sao: nội dung đã được ghi trên máy, buổi sau agent sẽ tự lưu nốt.

Agent phỏng vấn theo 3 giai đoạn: **1. Bức tranh tổng thể** → **2. Danh sách tính năng** → **3. Làm rõ từng tính năng** (từ câu chuyện thật, tới các bước, thông tin, tình trạng, ngoại lệ, quyền…).

## Dành cho dev

1. Phỏng vấn được push thẳng lên `main`. Xem các commit mới: `git pull && git log --oneline`.
2. Mở Claude Code, gõ `/review` (VD: "review các thay đổi từ commit abc123").
3. Chưa đủ → để agent ghi câu hỏi vào `open-questions.md`, commit, push. Lần `/interview` sau agent sẽ hỏi chuyên gia các câu đó trước.

Dev chỉ kiểm tra **khuôn** (đủ mục, có ví dụ, không mâu thuẫn), không cần phán xét **nội dung** nghiệp vụ.

## Không dùng IDE?

Có thể dùng trên claude.ai: tạo Project, dán phần nội dung của `.claude/skills/interview/SKILL.md` (bỏ đoạn đầu giữa hai dấu `---`) vào Instructions, thêm các file trong `domain/` vào project. Khi đó agent không ghi file trực tiếp được, chuyên gia phải copy kết quả gửi dev.
