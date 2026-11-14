INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_EXP_MEST.SET_IS_NOT_TAKEN.ALLOW_FOR_PAID_PRESCRIPTION','',
'1: Cho phép đánh dấu “đơn không lấy” đối với cả các đơn đã thanh toán. Trong trường hợp này sẽ tự động cập nhật đơn thành “không thực hiện” trên bảng kê, nhưng vẫn giữ nguyên số lượng, giá tiền trên hóa đơn.'|| CHR(13) || CHR(10) ||
'0: Không cho phép đánh dấu “đơn không lấy” đối với các đơn đã thanh toán.', '01078',  'HIS.Desktop.Plugins.HisExportMestMedicine'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_EXP_MEST.SET_IS_NOT_TAKEN.ALLOW_FOR_PAID_PRESCRIPTION');
