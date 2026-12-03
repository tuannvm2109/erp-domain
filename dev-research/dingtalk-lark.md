# DingTalk + Lark

Liên quan: F-35 (kết nối DingTalk, Lark), OQ-004 (DingTalk: lấy dữ liệu về hay gửi lên?).

## DingTalk
- ✅ **Gửi tin vào nhóm** dễ: thêm "custom bot" vào nhóm, nhận webhook URL, gọi API kèm chữ ký (`timestamp` + `sign`) nếu bật bảo mật ký. [1]
- ✅ Gửi qua webhook chỉ hỗ trợ text, markdown…; **file, audio, video phải gửi qua API của app** (không qua webhook). [2]
- 🟡 Custom bot chỉ thêm được vào nhóm nội bộ và chỉ thêm từ bản DingTalk desktop. [3]
- 🟡 Muốn gửi file hoặc làm nhiều hơn: admin tổ chức DingTalk tạo **internal enterprise app** trên DingTalk Open Platform. [4]
- ❓ **Đọc file Excel đang lưu trên DingTalk** (báo cáo sàn, file ads đối soát, invoice Facebook): chưa kiểm tra API Drive/Space của DingTalk. Tuỳ câu trả lời OQ-004:
  - Nếu hệ thống chỉ **gửi báo cáo lên** DingTalk → dễ (bot / app).
  - Nếu hệ thống **đọc file từ** DingTalk → cần research API lưu trữ, và file Excel từ sàn thì định dạng không ổn định. Tốt hơn là lấy thẳng từ API sàn.

## Lark (Larksuite)
- 🟡 Lark (quốc tế, `open.larksuite.com`) và Feishu (Trung Quốc, `open.feishu.cn`) dùng chung SDK nhưng là **hai hệ sinh thái tách biệt**. Phải biết sếp dùng bản nào. [5]
- 🟡 Tạo **Custom App** trong Developer Console của tổ chức, lấy App ID + App Secret. [5]
- 🟡 Bản Lark **miễn phí giới hạn 10.000 lượt gọi API/tháng** cho custom app; bản trả phí không giới hạn. [6] → Đồng bộ thường xuyên sẽ vượt nhanh.

## Câu hỏi cho chuyên gia
- DingTalk và Lark: công ty dùng song song hay đang chuyển từ cái này sang cái kia? Cái nào là nơi "chính thức"?
- Bản Lark đang dùng là free hay trả phí, quốc tế hay Feishu?

## Nguồn
1. DingTalk, Custom bot gửi tin nhóm: https://help.dingtalk.io/open/development/custom-robots-send-group-messages.md
2. DingTalk, Loại tin nhắn của bot: https://help.dingtalk.io/open/development/robot-message-type.md
3. Tencent Cloud, thêm bot DingTalk: https://intl.cloud.tencent.com/document/product/248/66882
4. Tencent Cloud, tạo app DingTalk nội bộ: https://intl.cloud.tencent.com/document/product/1270/71790
5. Craft Agents, Lark/Feishu: https://agents.craft.do/docs/messaging/lark
6. Alibaba Cloud, giới hạn API Lark: https://www.alibabacloud.com/help/en/support/latest/how-to-integrate-and-use-alibaba-cloud-exclusive-services-in
