INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.EXP_MEST.CALL_PATIENT_FORMAT', '', 
'Khai báo định dạng câu thông báo gọi bệnh nhân tại phòng phát thuốc.'|| CHR(13) || CHR(10) ||
'Giá trị khai báo theo dạng “Mời bệnh nhân <#PATIENT_NAME;><#PATIENT_DOB;><#PATIENT_ADDRESS;> vào phòng <#ROOM_NAME;> để nhận thuốc”.' || CHR(13) || CHR(10) ||
'Trong đó: “Mời bệnh nhân”,  “vào phòng”, “để nhận thuốc” là các câu đọc do triển khai tự điền.' || CHR(13) || CHR(10) ||
'<#PATIENT_NAME;>,<#PATIENT_DOB;>,<#PATIENT_ADDRESS;> <#ROOM_NAME;> là các key chứa giá trị do phần mềm cung cấp.' || CHR(13) || CHR(10) ||
'Các key mà phần mềm cung cấp bao gồm:' || CHR(13) || CHR(10) ||
'- <#PATIENT_NAME;>: Tên bệnh nhân' || CHR(13) || CHR(10) ||
'- <#PATIENT_DOB;>: Năm sinh của bệnh nhân' || CHR(13) || CHR(10) ||
'- <#PATIENT_ADDRESS;>: Địa chỉ của bệnh nhân' || CHR(13) || CHR(10) ||
'- <#ROOM_NAME;>: Tên phòng đang làm việc', '01048',  'HIS.Desktop.Plugins.HisExportMestMedicine'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.EXP_MEST.CALL_PATIENT_FORMAT');