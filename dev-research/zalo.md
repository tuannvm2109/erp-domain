# Zalo

Liên quan: F-09 (08:30 mỗi sáng gửi tóm tắt AI vào nhóm Zalo, mỗi brand một tin), F-14 (thay đổi lớn về ngân sách phải duyệt qua Zalo).

## Cập nhật 2026-12-04: Zalo Bot Platform (chuyên gia chọn — integrations QT-05)

Research lần đầu bỏ sót sản phẩm này. **Zalo Bot Platform** (`bot.zapps.me`, tài liệu `bot.zaloplatforms.com`) tách biệt với Zalo OA:
- 🟡 Tạo bot bằng tài khoản Zalo tại bot.zapps.me, nhận Bot Token, cấu hình webhook. [8]
- 🟡 Có SDK Python/Node và API dạng `sendMessage(chat_id, text)` tại `https://bot-api.zapps.me`. [9][10]
- 🟡 Có node n8n cho Zalo Bot Platform. [10]
- ❓ **Gửi vào nhóm:** nguồn không thống nhất — một tài liệu tích hợp ghi Bot API hỗ trợ cả chat 1-1 và nhóm, bản khác ghi "thử nghiệm, chỉ hỗ trợ 1-1". [11][12]

**Việc phải làm trước khi code F-09:** tạo 1 bot, thêm vào một nhóm Zalo thử, gửi 1 tin qua API. Nếu không gửi được vào nhóm → quay lại phương án GMF (bên dưới) hoặc gửi 1-1 cho từng người.
Thiết kế đã để sẵn: `integration.zalo_target(chat_id)` + `integration.outbound_message`, nên đổi kênh không phải sửa mô hình.

## ⚠️ Điểm mấu chốt (Zalo OA)
API chính thức của **Zalo Official Account (OA)** không dành cho tài khoản cá nhân.
→ Qua OA, hệ thống **không gửi được vào các nhóm Zalo cá nhân mà nhân viên đang dùng**. Chỉ gửi được vào **nhóm GMF do OA tạo và quản lý**.

## Nhóm GMF (Group Management Function)
- ✅ GMF là nhóm chat do OA doanh nghiệp tạo và quản lý; chỉ dành cho OA đang dùng Gói dịch vụ OA. [1]
- ✅ Có 4 cỡ nhóm: 10, 50, 100, 1000 thành viên. [1]
- ✅ OA gửi tin vào nhóm qua OA Manager hoặc **OA OpenAPI**. [2]
- ✅ App gửi tin nhóm phải được bật quyền gửi tin và thông báo qua OA. [3]
- ✅ Có webhook khi thành viên gửi tin vào nhóm → về lý thuyết làm được luồng "duyệt qua Zalo" (F-14): hệ thống gửi yêu cầu, người duyệt trả lời trong nhóm, webhook nhận câu trả lời. [4] ❓ Cần thiết kế cách nhận diện "đồng ý / từ chối" cho chắc chắn (nút bấm hay từ khoá).
- ✅ Chi phí (đã gồm VAT): phí duy trì nhóm/tháng khoảng 25.000đ (GMF-10) đến 300.000đ (GMF-1000); nhóm có sẵn theo gói thì không tính thêm. [5]
- 🟡 Từ 01/06/2026 Zalo OA có 4 gói mới; ví dụ gói Tăng trưởng có API, chatbot và 1 nhóm GMF-100. Tin OA gửi vào nhóm được ghi là miễn phí đến 31/12/2026. [6] → Kiểm tra lại bảng giá năm 2027.

## Không nên dùng
- 🟡 Có thư viện Zalo **không chính thức** giả lập tài khoản cá nhân để gửi tin vào nhóm thường. [7] Rủi ro bị khoá tài khoản, vi phạm điều khoản, dễ hỏng khi Zalo đổi giao thức. **Không dùng cho hệ thống chính thức.**

## Câu hỏi cho chuyên gia
- Nhóm Zalo nhận tóm tắt hằng sáng gồm những ai? Có chấp nhận chuyển sang nhóm mới do OA của Eroc tạo không?
- Eroc đã có Zalo OA chưa, đang dùng gói nào?
- Nếu không, có chấp nhận nhận tóm tắt trên DingTalk/Lark (dễ tích hợp hơn) hoặc ngay trong hệ thống không?

## Nguồn
1. Zalo OA, Quản lý nhóm (GMF): https://oa.zalo.me/home/documents/guides/quan-ly-nhom-gmf_1954166378348758227
2. Zalo OA, Chính sách GMF: https://oa.zalo.me/home/documents/policy/tinh-nang-quan-ly-nhom
3. Zalo Developers, Điều kiện gửi tin nhắn nhóm: https://developers.zalo.me/docs/official-account/nhom-chat-gmf/tin-nhan/condition
4. Zalo Developers, Webhook tin nhắn nhóm: https://developers.zalo.me/docs/official-account/webhook/nhom-chat-gmf/messgae_webhook
5. Zalo Solutions, Bảng giá dịch vụ OA: https://zalo.solutions/oa/pricing
6. Subiz, Chi phí sử dụng Zalo OA: https://subiz.com.vn/blog/chi-phi-su-dung-zalo-oa.html
7. Ví dụ thư viện không chính thức: https://app.unpkg.com/@warriorteam/zalo-personal@1.4.1/files/HUONG_DAN_SU_DUNG.md
8. chat-sdk.dev, Zalo Bot setup: https://chat-sdk.dev/adapters/community/zalo
9. Context7, Zalo Bot Platform docs: https://context7.com/websites/bot_zaloplatforms/llms.txt?tokens=10000
10. n8n node Zalo Bot: https://frontend-f26.pages.dev/package/n8n-nodes-zalo-bot-me/zalobot/Default:Send%20Message
11. OpenClaw, Zalo channel (bản TH: 1-1 và nhóm): https://docs.openclaw.ai/th/channels/zalo
12. OpenClaw, Zalo channel (bản 2026.3: thử nghiệm, chỉ 1-1): https://app.unpkg.com/openclaw@2026.3.23-2/files/docs/channels/zalo.md
