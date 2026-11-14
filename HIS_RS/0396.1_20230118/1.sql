UPDATE HIS_CONFIG set CONFIG_CODE = '01028' where KEY = 'HIS.Desktop.Plugins.AssignPrescription.DrugStoreComboboxOption';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.BILL_OPTION', '0', 
'Tùy chọn áp dụng cấu hình xử lý tự động tích "không lấy" theo khoảng thời gian cấu hình trong cấu hình hệ thống HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng với các đơn chưa phát sinh biên lai (thanh toán, tạm ứng dịch vụ)' || CHR(13) || CHR(10) ||
'- Khác 1: Áp dụng với tất cả các đơn.', '01029',  'HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.BILL_OPTION');