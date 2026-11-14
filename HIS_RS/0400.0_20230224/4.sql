INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.TRANSACTION_ROOM.CALL_PATIENT_FORMAT', 'Mời bệnh nhân <#PATIENT_NAME;> vào phòng <#ROOM_NAME;> để làm thủ tục thanh toán', 
'Khai báo định dạng câu thông báo gọi bệnh nhân tại phòng thu ngân.'|| CHR(13) || CHR(10) ||
'Giá trị khai báo theo dạng “Mời bệnh nhân <#PATIENT_NAME;> vào phòng <#ROOM_NAME;> để làm thủ tục thanh toán”.' || CHR(13) || CHR(10) ||
'Trong đó: “Mời bệnh nhân”,  “vào phòng”, “để làm thủ tục thanh toán” là các câu đọc do triển khai tự điền.' || CHR(13) || CHR(10) ||
'<#PATIENT_NAME;>, <#ROOM_NAME;> là các key chứa giá trị do phần mềm cung cấp. Các key mà phần mềm cung cấp bao gồm:' || CHR(13) || CHR(10) ||
'Các key mà phần mềm cung cấp bao gồm:' || CHR(13) || CHR(10) ||
' - <#PATIENT_NAME;>: Tên bệnh nhân' || CHR(13) || CHR(10) ||
' - <#ROOM_NAME;>: Tên phòng thu ngân' || CHR(13) || CHR(10) ||
' - <#GATE_NUMBER;>: Số quầy người dùng nhập' || CHR(13) || CHR(10) ||
' - <#GATE_NAME;>: Tên của quầy thu ngân (có dạng: “Quầy thu ngân số XX”, trong XX là số quầy mà người dùng nhập)', '01035',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.TRANSACTION_ROOM.CALL_PATIENT_FORMAT');