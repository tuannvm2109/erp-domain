# Duyệt dùng chung

> Trạng thái: Nháp (đã đủ 11 bước, chuyên gia xác nhận tóm tắt 2026-12-03) | Người cung cấp: chuyên gia nghiệp vụ (Dev, người phụ trách triển khai) | Cập nhật: 2026-12-03

## 1. Mục đích
Cơ chế duyệt dùng chung cho nhiều loại giấy tờ trong công ty.

Hiện tại: các quy trình duyệt đang chạy trên DingTalk, duyệt qua nhiều phòng ban, khá rối. Chuyên gia cho biết nghiệp vụ duyệt hiện tại có thể xem từ DingTalk (chưa lấy được, xem mục 10).

Những gì chuyên gia đã nói:
| Loại giấy tờ | Ai duyệt |
|---|---|
| Đơn nghỉ phép | Quản lý trực tiếp và phòng Nhân sự |
| Bài viết | Quản lý. Có thể cấp quyền để nhân viên tự duyệt |
| Media (order media) | Trưởng phòng Video. Media quan trọng: thêm trưởng phòng Content (Nội dung), có khi cả CEO cùng duyệt; người gửi tự chọn người duyệt (QT-09). Có thể cấp quyền để nhân viên tự duyệt |
| Ads (thay đổi ngân sách quảng cáo, F-14) | Trưởng phòng Marketing. Có thể cấp quyền để nhân viên tự duyệt |

Theo chuyên gia, những thứ phải duyệt thường gặp nhất là: xin chi phí, phiếu xuất kho, phiếu quà tặng, plan marketing.

## 2. Thuật ngữ
Chưa có

## 3. Đối tượng
Chưa có

## 4. Vòng đời / trạng thái
Chưa có danh sách tình trạng đầy đủ. Đã biết:

- **Duyệt lần lượt:** người sau chỉ duyệt khi người trước đã duyệt (QT-02).
- **Trả về:** người duyệt không đồng ý thì trả về bước duyệt ngay trước đó, để bước đó xem lại và trình duyệt lại (QT-03).
- **Từ chối hẳn / rút đơn:** cấp nhận giấy tờ bị trả về có thể dừng hẳn (QT-04).
- **Uỷ quyền:** người duyệt vắng có thể uỷ quyền (QT-05).

- **Bình luận:** mỗi bước duyệt có bình luận; trả về kèm bình luận cần bổ sung gì (QT-07).
- **Nhắc:** có nút nhắc, hạn mặc định 15 ngày (QT-06).

Danh sách tình trạng (chuyên gia chốt 2026-12-04, trả lời câu hỏi dev): **Nháp** (đã lưu, chưa gửi) → **Chờ duyệt** (ghi rõ đang ở bước nào) → **Bị trả về** → kết thúc ở một trong: **Đã duyệt**, **Bị từ chối**, **Đã rút**, **Tự huỷ** (quá 15 ngày, QT-06). Không cần đổi tên cho giống DingTalk.

## 5. Quy tắc nghiệp vụ
Chuyên gia yêu cầu làm quy trình duyệt cơ bản trước, chưa cần theo đúng quy trình DingTalk hiện tại.

### QT-01: Việc liên quan phòng nào thì trưởng phòng đó duyệt
- **Khi:** có một thứ cần duyệt.
- **Nếu:** nó liên quan tới một phòng ban.
- **Thì:** trưởng bộ phận của phòng đó duyệt.
- **Ví dụ:** một bài viết của phòng Marketing do trưởng phòng Marketing duyệt. Một phiếu xuất kho do trưởng phòng Kho duyệt.
- **Ngoại lệ:** việc liên quan tới tiền theo QT-02. Bài viết, media, ads: người đang duyệt loại đó cấp quyền cho nhân viên tự duyệt (media: trưởng phòng Video; ads: trưởng phòng Marketing; bài viết: quản lý duyệt bài) (chuyên gia chốt 2026-12-04). Ví dụ (giả định): nhân viên A phòng Content đăng bài đều, chưa sai lần nào; trưởng phòng Content cho A tự duyệt bài viết, từ đó bài của A không chờ duyệt. Chưa rõ: việc liên quan nhiều phòng thì sao.

### QT-02: Việc liên quan tới tiền: người duyệt đầu do người gửi chọn, rồi Kế toán trưởng → CFO → CEO
- **Khi:** có một thứ cần duyệt liên quan tới tiền (đề nghị thanh toán, tạm ứng…).
- **Thì:** người gửi chọn 1 người duyệt trước (ví dụ trưởng phòng của mình), sau đó đi đúng luồng Kế toán trưởng → CFO → CEO. Áp dụng cho mọi luồng duyệt liên quan tới tiền. Bước kế toán là Kế toán trưởng (chuyên gia chốt 2026-12-04, trả lời câu hỏi dev). Người sau chỉ duyệt khi người trước đã duyệt. Khoản nhỏ cũng phải qua đủ.
- **Ví dụ:** một nhân viên Marketing đề nghị thanh toán 500.000đ tiền thuê studio quay. Nhân viên chọn trưởng phòng Marketing duyệt trước; trưởng phòng duyệt xong mới tới Kế toán trưởng, rồi CFO, rồi CEO. Dù chỉ 500.000đ vẫn phải qua đủ.
- **Người duyệt đầu:** người gửi chọn được bất kỳ ai phù hợp (trưởng phòng, kế toán viên với hoá đơn đơn giản…). Phần sau luôn cố định Kế toán trưởng → CFO → CEO.
- **Chưa rõ:** hoá đơn "đơn giản" là thế nào, ai quyết định thêm kế toán viên; có cần trưởng phòng của người đề nghị duyệt trước không.

### QT-03: Không đồng ý thì trả về bước trước để trình lại
- **Khi:** người duyệt ở một bước không đồng ý.
- **Thì:** giấy tờ được trả về bước duyệt ngay trước đó, để bước đó xem lại và trình duyệt lại.
- **Ví dụ:** đề nghị thanh toán 500.000đ đã qua Kế toán trưởng, tới CFO thì CFO không đồng ý. Đề nghị quay về Kế toán trưởng; Kế toán trưởng xem lại rồi trình lại lên CFO.
- **Người duyệt đầu tiên không đồng ý:** trả về người gửi (cấp trước đó) để sửa và gửi lại.
- **Ngoại lệ:** xem QT-04.

### QT-04: Không làm nữa thì từ chối hẳn hoặc rút đơn
- **Khi:** giấy tờ bị trả về một cấp, và cấp đó quyết định không triển khai nữa.
- **Thì:** cấp đó từ chối hẳn (nếu là người duyệt) hoặc rút đơn (nếu là người gửi). Giấy tờ kết thúc, không đi tiếp.
- **Ví dụ:** đề nghị thanh toán 500.000đ bị CFO trả về Kế toán trưởng. Kế toán trưởng thấy không cần chi nữa nên từ chối hẳn. Hoặc: Kế toán trưởng trả về nhân viên Marketing đã gửi, nhân viên thấy không cần thuê studio nữa nên rút đơn.
- **Rút đơn:** người gửi được rút đơn khi đơn đang chờ duyệt (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-05: Người duyệt có thể uỷ quyền
- **Thì:** có tình trạng uỷ quyền: người duyệt vắng mặt có thể uỷ quyền cho người khác duyệt thay. Chỉ được uỷ quyền lên cấp cao hơn mình.
- **Không áp dụng:** việc liên quan tới tiền (QT-02) không được uỷ quyền, phải đi đúng luồng Kế toán trưởng → CFO → CEO.
- **Ví dụ:** trưởng phòng Marketing đi công tác, uỷ quyền cho CEO duyệt bài viết thay. Trưởng phòng Marketing không được uỷ quyền cho một nhân viên Marketing. CFO đi công tác 5 ngày thì không uỷ quyền phần duyệt tiền cho Kế toán trưởng được; đề nghị thanh toán phải chờ CFO.
- **Cách uỷ quyền:** theo khoảng ngày; uỷ cho người do mình chọn trong phòng hoặc cấp trên của mình (agent đề xuất, chuyên gia đồng ý 2026-12-04). Ví dụ (giả định): trưởng phòng Kho nghỉ 10/12–12/12, uỷ quyền cho phó phòng Kho trong 3 ngày đó.

### QT-06: Nhắc người duyệt, hạn mặc định 15 ngày
- **Thì:** có nút "nhắc" để người gửi nhắc người duyệt. Thời hạn duyệt mặc định là 15 ngày, tính cho cả quá trình (từ lúc gửi tới khi người duyệt cuối cùng duyệt xong). Quá hạn mà chưa duyệt xong thì đơn tự huỷ.
- **Ví dụ:** nhân viên gửi đề nghị thanh toán ngày 01/12. Kế toán trưởng duyệt ngày 05/12, CFO để lâu chưa duyệt; nhân viên bấm nhắc CFO. Tới khoảng 16/12 mà CEO vẫn chưa duyệt xong thì đơn tự huỷ.
- **Chi tiết:** 15 ngày tính từ lần gửi gần nhất (gửi lại sau khi bị trả về thì tính lại). Người gửi được bấm nhắc, tối đa 1 lần/ngày. Báo trước 3 ngày khi đơn sắp quá hạn (agent đề xuất, chuyên gia đồng ý 2026-12-04). Chưa rõ: hạn 15 ngày có sửa được cho từng loại giấy tờ không.

### QT-07: Mỗi lần duyệt có bình luận
- **Thì:** ở mỗi bước duyệt, người duyệt viết được bình luận. Khi trả về, bình luận nói rõ cần bổ sung gì. Người phụ trách bổ sung xong thì gửi duyệt tiếp.
- **Ví dụ:** sếp trả về một đề xuất với bình luận "em bổ sung chỉ số ROAS cho anh". Người phụ trách bổ sung ROAS xong rồi gửi duyệt tiếp.
- **Bắt buộc:** trả về hoặc từ chối phải ghi lý do (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-08: Chỉ người trong luồng và người được CC xem được giấy tờ
- **Thì:** một giấy tờ đang duyệt chỉ những người sau xem được: người gửi, những người duyệt trong luồng, và người được CC vào giấy tờ đó.
- **Ví dụ:** nhân viên Kho gửi phiếu xuất kho, luồng duyệt là trưởng phòng Kho, có CC nhân viên Vận hành phụ trách brand. Ba người này xem được phiếu. Nhân viên Kho khác không xem được.
- **CC:** người gửi và người duyệt đều được thêm người CC; người được CC xem và bình luận được. Ban Giám đốc xem được mọi giấy tờ, kể cả đơn nghỉ phép, dù không nằm trong luồng duyệt (agent đề xuất, chuyên gia đồng ý 2026-12-04; xác nhận lại OQ-012).

### QT-09: Người gửi chọn người duyệt cho từng cấp
- **Thì:** khi tạo giấy tờ cần duyệt, có mục để người gửi chọn người duyệt cho từng cấp (cấp 1, cấp 2…). Nhờ vậy luồng duyệt tuỳ chỉnh được theo từng trường hợp.
- **Ví dụ:** nhân viên gửi order một media bình thường, chọn cấp 1 là trưởng phòng Video. Với một media quan trọng, nhân viên chọn thêm trưởng phòng Content và CEO cùng duyệt.
- **Việc liên quan tới tiền:** chỉ chọn được 1 người duyệt đầu; phần sau cố định Kế toán trưởng → CFO → CEO (QT-02) (chuyên gia chốt 2026-12-04, trả lời câu hỏi dev).
- **Gợi ý:** hệ thống gợi ý sẵn người duyệt theo QT-01, người gửi sửa lại được (agent đề xuất, chuyên gia đồng ý 2026-12-04).

### QT-10: Plan marketing và phiếu quà tặng do cấp cao hơn người lập duyệt
- **Khi:** có plan marketing hoặc phiếu quà tặng cần duyệt.
- **Thì:** cấp cao hơn phòng lập ra nó duyệt. Plan marketing của một phòng: người đứng đầu phòng đó duyệt (ví dụ plan của phòng B2B do Giám đốc B2B duyệt). Plan marketing chung của công ty: CEO duyệt. Phiếu quà tặng: phòng nào lập thì cấp cao hơn của phòng đó duyệt; vì là xuất hàng hoá, sau đó đi theo luồng tiền Kế toán trưởng → CFO → CEO (QT-02). Kế toán duyệt thật: thấy sai thì trả về (QT-03) (chuyên gia chốt 2026-12-04).
- **Người lập là trưởng phòng:** plan marketing do CEO duyệt. Phiếu quà tặng: trưởng phòng vẫn phải lập đơn, đi luồng Kế toán trưởng → CFO → CEO (chuyên gia chốt 2026-12-04).
- **Ví dụ (giả định):** phòng B2B lập plan marketing tháng 12 cho chuỗi CellphoneS: Giám đốc B2B duyệt. Plan marketing chung dịp Tết của công ty: CEO duyệt. Nhân viên Booking lập phiếu quà tặng 20 tai nghe cho KOC: trưởng phòng Booking duyệt, rồi Kế toán trưởng → CFO → CEO. Kế toán thấy số lượng ghi sai thì trả về. Trưởng phòng Booking tự lập phiếu: đi thẳng Kế toán trưởng → CFO → CEO. Trưởng phòng Marketing lập plan marketing: CEO duyệt.

## 6. Vai trò và quyền
Chưa có

## 7. Thông báo
| Khi nào | Ai nhận |
|---|---|
| Có giấy tờ mới chờ duyệt ở một bước | Người duyệt ở bước đó |
| Người gửi bấm nhắc (QT-06) | Người duyệt đang giữ giấy tờ |
| Bị trả về (QT-03) | Cấp nhận lại giấy tờ |
| Duyệt xong hết, bị từ chối hẳn, bị rút (QT-04), hoặc tự huỷ do quá hạn (QT-06) | Người gửi và những người đã duyệt |

Tự huỷ do quá hạn: báo giống các trường hợp kết thúc khác; báo trước 3 ngày khi sắp hết hạn (agent đề xuất, chuyên gia đồng ý 2026-12-04).

## 8. Liên quan tới vùng khác
Chưa có

## 9. Số liệu và báo cáo
Chuyên gia cho biết các loại duyệt chủ yếu là xin chi phí, phiếu xuất kho, phiếu quà tặng, plan marketing, và số liệu cần xoay quanh các loại này. Cần xem (agent đề xuất, chuyên gia đồng ý 2026-12-04):
- Số đơn đang chờ của từng người duyệt.
- Thời gian duyệt trung bình (ví dụ giả định: phiếu quà tặng trung bình 2 ngày mới duyệt xong).
- Đơn quá hạn 15 ngày chưa ai duyệt (QT-06).
- Số đơn theo từng loại mỗi tháng (ví dụ giả định: tháng 12 có 40 phiếu quà tặng, 12 plan marketing).

Về biểu mẫu: các loại xin chi phí đã có rất nhiều biểu mẫu online, công ty đang làm qua DingTalk. Chuyên gia đề xuất sao chép các biểu mẫu này về hệ thống mới cho nhanh.

## 10. Câu hỏi chưa trả lời
- [ ] (Không bắt buộc) Quy trình duyệt hiện tại trên DingTalk: chuyên gia chọn làm quy trình cơ bản trước (QT-01, QT-02).
- [x] Đơn nghỉ phép: quản lý trực tiếp duyệt trước rồi tới Nhân sự, hay cả hai cùng duyệt, hay một trong hai là đủ? → Quản lý trực tiếp trước rồi Nhân sự (đã chốt ở `contexts/hr/` QT-02).
- [x] Ai được cấp quyền tự duyệt cho nhân viên (bài viết, media, ads)? → Người đang duyệt loại đó (QT-01).
- [x] Số liệu cụ thể cần xem về duyệt. → Gói 4 số liệu (mục 9).
- [x] Các loại khác (đề nghị thanh toán, tạm ứng, kết quả công việc, phiếu kho…) ai duyệt? Đã rõ: phiếu xuất kho do trưởng phòng Kho (QT-01); kết quả công việc không cần duyệt (`contexts/tasks/` QT-02); thanh toán, tạm ứng để sau cùng phần kế toán. Phiếu quà tặng, plan marketing: cấp cao hơn người lập duyệt; phiếu quà tặng qua thêm Kế toán (QT-10).
- [x] QT-10: người lập là trưởng phòng thì "cấp cao hơn" là ai; Kế toán ở bước phiếu quà tặng duyệt hay chỉ ghi nhận. → Plan: CEO; phiếu quà tặng: luồng Kế toán trưởng → CFO → CEO; Kế toán duyệt thật, sai trả về.
