# Bộ máy duyệt dùng chung

Nguồn nghiệp vụ: `approval` QT-01..QT-10, mục 4 (tình trạng chốt 2026-12-04); `finance` QT-02, QT-03; `advertising` QT-04; `hr` QT-02; `marketing-content` QT-03.
Bảng: `schema/02_approval.sql`.

## 1. Ai dùng bộ máy này

| Loại (`request_type`) | Vùng | Luồng |
|---|---|---|
| POST, MEDIA | Marketing & nội dung | Tự do: người gửi chọn người duyệt từng cấp; gợi ý TP liên quan; quản lý có thể cấp quyền tự duyệt |
| MARKETING_PLAN | Marketing | Tự do; gợi ý người đứng đầu phòng lập plan, plan chung hoặc người lập là trưởng phòng → CEO (QT-10) |
| AD_BUDGET_INCREASE | Quảng cáo | **Tiền** |
| GIFT_SLIP | Kho / Booking | **Tiền** (trưởng phòng tự lập thì bỏ bước đầu) |
| PAYMENT, ADVANCE | Thu chi (để sau) | **Tiền** |
| LEAVE, LATE_EARLY, OVERTIME, BUSINESS_TRIP, MISSED_CHECKIN | Nhân sự | Quản lý trực tiếp → Nhân sự (cố định) |

Thêm loại mới = thêm 1 dòng `approval.request_type` (+ các bước cố định), không sửa code.

## 2. Đối tượng

| Bảng | Là gì |
|---|---|
| `request_type` | Loại giấy tờ: kiểu luồng (`free`/`money`), cách chọn người duyệt đầu, hạn (15 ngày), có cho tự duyệt không, biểu mẫu |
| `request_type_fixed_step` | Các bước cố định sau bước đầu: luồng tiền = KTT → CFO → CEO; đơn từ = Nhân sự |
| `request` | Một đơn: người gửi, đối tượng gắn kèm (`subject_type/subject_id`), số tiền, tình trạng, bước hiện tại, hạn |
| `step` | Một bước duyệt × một lượt. Bị trả về rồi trình lại thì **thêm lượt mới**, không ghi đè lượt cũ |
| `cc` | Người được CC (QT-08) |
| `action` | Nhật ký: gửi, duyệt, trả về, từ chối, rút, nhắc, bình luận, tự huỷ, sửa (lưu số tiền trước/sau) |
| `delegation` | Uỷ quyền theo khoảng thời gian (QT-05) |

## 3. Tình trạng của đơn

```mermaid
stateDiagram-v2
    [*] --> draft: tạo
    draft --> pending: gửi
    pending --> pending: duyệt (chưa phải bước cuối)
    pending --> approved: duyệt bước cuối
    pending --> returned: bước 1 trả về người gửi
    pending --> pending: bước n>1 trả về bước n-1
    returned --> pending: người gửi sửa, gửi lại
    pending --> rejected: người duyệt từ chối hẳn
    returned --> withdrawn: người gửi rút
    pending --> expired: quá hạn 15 ngày
    returned --> expired: quá hạn 15 ngày
    approved --> [*]
    rejected --> [*]
    withdrawn --> [*]
    expired --> [*]
```

Tên hiển thị (chuyên gia chốt): Nháp, Chờ duyệt (ghi rõ bước), Bị trả về, Đã duyệt, Bị từ chối, Đã rút, Tự huỷ.

## 4. Các thao tác

| Thao tác | Ai | Hệ thống làm gì | Quy tắc |
|---|---|---|---|
| **Gửi** | Người gửi | Dựng các bước: bước người gửi chọn + bước cố định theo loại. Tính `due_at = submitted_at + due_days`. Bước 1 → `pending`, còn lại `waiting`. Báo người duyệt bước 1 | QT-01, QT-02, QT-09 |
| **Duyệt** | Người duyệt bước hiện tại (hoặc người được uỷ quyền) | Bước → `approved`; bước kế → `pending`; hết bước → đơn `approved`, phát sự kiện `approval.approved` | QT-02 |
| **Tự duyệt** | Người gửi có quyền `APPROVAL.SELF_APPROVE_*` | Vẫn tạo bước, đánh dấu `auto_approved = true` để nhật ký đầy đủ | approval mục 1 |
| **Trả về** | Người duyệt bước n | Bước n → `returned`, bắt buộc bình luận. n=1: đơn → `returned`, người gửi sửa. n>1: tạo lượt mới cho bước n-1 → `pending` | QT-03, QT-07 |
| **Sửa khi bị trả về** | Người đang giữ đơn | Sửa `form_data`/số tiền, ghi `action='edit'` với dữ liệu trước/sau | finance QT-03 |
| **Từ chối hẳn** | Người duyệt đang giữ đơn | Đơn → `rejected`, kết thúc | QT-04 |
| **Rút** | Người gửi, khi đơn đang ở mình (bị trả về) | Đơn → `withdrawn` | QT-04 (rút khi đang chờ duyệt: chưa rõ, tạm cho phép) |
| **Nhắc** | Người gửi | Gửi thông báo cho người đang giữ | QT-06 |
| **Bình luận** | Người gửi, người duyệt (CC: chưa rõ) | Ghi `action='comment'` | QT-07 |
| **Tự huỷ** | Job hệ thống | Quá `due_at` mà chưa `approved` → `expired`; trước 3 ngày báo cảnh báo | QT-06, mục 7 |

## 5. Luồng tiền

```
[người duyệt đầu do người gửi chọn]  →  Kế toán trưởng  →  CFO  →  CEO
        (step 1, is_fixed=false)          (fixed)         (fixed)  (fixed)
```

- Người gửi chỉ chọn được **1** người duyệt đầu; 3 bước sau khoá (`is_fixed`), không đổi người, không uỷ quyền.
- Trưởng phòng tự lập phiếu quà tặng: không có bước đầu, đi thẳng KTT.
- Khoản nhỏ cũng đi đủ luồng (QT-02); vượt ngân sách ads dù 1 triệu cũng đi luồng này (advertising QT-04).

## 6. Uỷ quyền

- `delegation(delegator, delegate, starts_at, ends_at)`. Khi tới lượt người vắng, người được uỷ quyền duyệt thay, `step.acted_by` ghi người thực duyệt.
- Kiểm khi tạo: người nhận uỷ quyền phải **cấp cao hơn** người uỷ quyền. Mình tạm hiểu "cấp cao hơn" là quản lý trực tiếp, trưởng bộ phận của phòng, hoặc BGĐ (chưa rõ — QT-05).
- Bước `is_fixed` của luồng tiền bỏ qua uỷ quyền.

## 7. Gắn với các vùng nghiệp vụ

Bộ máy duyệt **không gọi thẳng** vào các vùng. Khi đơn kết thúc, nó phát sự kiện (`approval.approved`, `approval.rejected`, `approval.expired`…) kèm `subject_type/subject_id`; vùng sở hữu tự xử lý:

| subject_type | Khi được duyệt |
|---|---|
| `ads.budget_change` | Cập nhật `ads.budget.approved_amount`, ghi `applied_at` |
| `content.brief` | Brief → `completed`, sinh `content.asset_link` từ `final_asset_url` |
| `hr.hr_request` | Đơn → `approved`, tính lại bảng công các ngày liên quan |
| `finance.money_request` | → `approved`, chờ kế toán chi |

## 8. Số liệu (approval mục 9)

Lấy trực tiếp từ bảng: đơn đang chờ theo người duyệt (`step.status='pending'`), thời gian duyệt trung bình (`closed_at - submitted_at`), đơn tự huỷ, số đơn theo loại theo tháng.

## 9. Chưa rõ (giữ dạng cấu hình)

- Gửi lại sau khi bị trả về có tính lại 15 ngày không → setting `approval.due_resets_on_resubmit` (tạm `false`).
- Hạn 15 ngày có khác theo loại không → cột `request_type.due_days`.
- Việc liên quan nhiều phòng ai duyệt → người gửi tự chọn (luồng tự do).
