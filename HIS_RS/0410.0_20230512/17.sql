UPDATE HIS_CONFIG SET DESCRIPTION = 'Thiết lập khi thanh toán trong trường hợp hồ sơ chưa kết thúc điều trị' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Chỉ chặn không cho phép thanh toán với bệnh nhân BHYT' || CHR(13) || CHR(10) ||
'- 2: Chặn không cho phép thanh toán với tất cả các đối tượng bệnh nhân' || CHR(13) || CHR(10) ||
'- 3: Ở màn hình "Viện phí", disable nút "Thanh toán" nhưng vẫn enable nút "Thu trực tiếp" và cho phép thực hiện thanh toán sử dụng nút này' || CHR(13) || CHR(10) ||
'- Giá trị khác: Cho phép thanh toán'
WHERE KEY = 'MOS.HIS_BILL.BHYT.MUST_FINISH_TREATMENT_BEFORE_BILLING';

COMMIT;