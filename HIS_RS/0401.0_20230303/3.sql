INSERT INTO HIS_CONFIG (KEY, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.PACS.API_INFORMATION',
'Cấu hình khai báo thông tin kết nối hệ thống PACS bằng API. Các giá trị khai báo theo thứ tự <Tên phần mềm>|<Api gửi chỉ định>|<Api hủy chỉ định>|<Api cập nhật bệnh nhân>|<Api cập nhật kết quả>'|| CHR(13) || CHR(10) ||
'Ví dụ: VRPACS|services/hl7/2.7/omi|services/hl7/2.7/omi|services/hl7/2.7/adt|services/hl7/2.7/oru'
, '01036', ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.PACS.API_INFORMATION');

UPDATE HIS_CONFIG
SET DESCRIPTION = 'Cấu hình loại hình kết nối khi tích hợp PACS.' || CHR(13) || CHR(10) ||
'- 1: TCP/IP' || CHR(13) || CHR(10) ||
'- 2: File' || CHR(13) || CHR(10) ||
'- 3: Api'
WHERE KEY ='MOS.PACS.CONNECTION_TYPE';

UPDATE HIS_CONFIG
SET DESCRIPTION = 'Cấu hình phiên bản HL7 sử dụng để tích hợp hệ thống PACS' || CHR(13) || CHR(10) ||
'- 1: Phiên bản 2.3.1' || CHR(13) || CHR(10) ||
'- 2: Phiên bản 2.4' || CHR(13) || CHR(10) ||
'- 3: Phiên bản 2.7'
WHERE KEY ='MOS.PACS.HL7VERSION';
COMMIT;