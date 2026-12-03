# MISA AMIS Kế toán

Liên quan: F-33 (kết nối MISA), F-19 (thu chi), F-25 (đối soát).

- ✅ AMIS Kế toán có tính năng **kết nối ứng dụng qua API**: cho phần mềm khác **đẩy dữ liệu vào** AMIS và tự lập chứng từ hạch toán. Bật trong *Các tiện ích và thiết lập → Kết nối ứng dụng → API kết nối*. [1]
- ✅ Chiều ngược lại có giới hạn: ví dụ từ bản R23 có thể đồng bộ **phiếu xuất kho từ AMIS sang** phần mềm khác. [2] Từ bản R20 có kết nối API cho phân hệ Mua hàng. [3]
- ✅ Trang hướng dẫn có link "chi tiết cho nhà phát triển". [1] → ❓ Tài liệu API chi tiết (endpoint, loại chứng từ hỗ trợ, xác thực) chưa đọc được, cần xin MISA hoặc đăng nhập AMIS.
- ❓ Eroc dùng **MISA AMIS (online)** hay **MISA SME (cài máy)**? Hai sản phẩm khác nhau, khả năng API khác nhau.

## Hướng thiết kế
- Xác định với chuyên gia + kế toán: dữ liệu đi **chiều nào**?
  - ERP → MISA: đề nghị thanh toán / tạm ứng đã duyệt thành chứng từ trong MISA. API hỗ trợ tốt chiều này.
  - MISA → ERP: số dư, công nợ, chi phí thực tế để làm dashboard. ❓ cần xác nhận API có hỗ trợ đọc không.

## Nguồn
1. MISA, Kết nối với các ứng dụng khác qua API: https://helpact.misa.vn/?p=12579
2. MISA, Đồng bộ phiếu xuất kho từ AMIS Kế toán: https://helpact.misa.vn/kb/ket-noi-api-cho-phep-dong-bo-phieu-xuat-kho-tu-amis-ke-toan/
3. MISA, Kết nối API phân hệ Mua hàng: https://helpact.misa.vn/?p=14738
