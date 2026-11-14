UPDATE HIS_CONFIG
SET DESCRIPTION =
'Cấu hình tính giá dịch vụ phẫu thuật thủ thuật phát sinh' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 0: Chỉ tính 1 phần giá (80% hoặc 50% tùy trường hợp) với dịch vụ PTTT phát sinh và phần chi phí còn lại bệnh nhân KHÔNG PHẢI thanh toán' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Trong trường hợp dịch vụ không có giá chênh lệch thì chỉ tính 1 phần giá (80% hoặc 50% tùy trường hợp) với dịch vụ PTTT phát sinh và phần chi phí còn lại bệnh nhân PHẢI thanh toán. Với trường hợp dịch vụ có giá chênh lệch sẽ tính tương tự cấu hình giá trị 0' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Chỉ tính 1 phần giá (80% hoặc 50% tùy trường hợp) với dịch vụ PTTT phát sinh và phần chi phí còn lại bệnh nhân PHẢI thanh toán cho cả trường hợp dịch vụ có giá chênh lệch và không có giá chênh lệch' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 3: Nhân tỷ lệ (80% hoặc 50% tùy trường hợp) vào CẢ đơn giá dịch vụ VÀ đơn giá BHYT của dịch vụ PTTT phát sinh; bệnh nhân phải thanh toán phần chênh lệch giữa hai giá này.' || CHR(13) || CHR(10) ||
'     Thành tiền DV = Đơn giá DV x Số lượng x Tỷ lệ' || CHR(13) || CHR(10) ||
'     Thành tiền BH = Đơn giá BH x Số lượng x Tỷ lệ' || CHR(13) || CHR(10) ||
'     Người bệnh tự trả = Thành tiền DV - Thành tiền BH' || CHR(13) || CHR(10) ||
'     Tỷ lệ thanh toán dịch vụ vẫn giữ theo quy định của BHYT.' || CHR(13) || CHR(10) ||
'     Áp dụng khi chỉ định dịch vụ PT/TT phát sinh đính kèm cùng kíp hoặc khác kíp (dịch vụ thứ 3 trở lên tính cùng tỷ lệ như dịch vụ thứ 2).'
WHERE KEY = 'MOS.BHYT.CALC_ARISING_SURG_PRICE_OPTION';
COMMIT;