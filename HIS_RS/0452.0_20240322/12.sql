INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.EPAYMENT.PATIENT_APP_PAYMENT_OPTION', '', 
'Thiết lập tùy chọn giao dịch sử dụng Một thẻ quốc gia trên ứng dụng Bệnh Nhân.' 
|| CHR(13) || CHR(10) || '1 - Cho phép giao dịch. Thực hiện tạm ứng hết tất cả các dịch vụ chưa tạm ứng và thanh toán', '01097',  'hpa_treatment/TreatmentDetailScreen'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.EPAYMENT.PATIENT_APP_PAYMENT_OPTION');