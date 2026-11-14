INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Mims.IsCheckPregnancyLactation', '0', 
'Bật tab Phân loại phụ nữ (mang thai / cho con bú) trên màn hình kê đơn và gửi thông tin PatientProfile sang MIMS'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng' || CHR(13) || CHR(10) ||
'- Khác 1 hoặc không có key: Không áp dụng, hành vi giữ nguyên như hiện tại', 
'01352', ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Mims.IsCheckPregnancyLactation');
COMMIT;