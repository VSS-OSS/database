INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_DEPARTMENT_TRAN.DEPARTMENT_IN_TIME_GREATER_THAN_INSTRUCTION_TIME', '', 
' - Cấu hình hệ thống kiểm tra thời gian tiếp nhận chuyển khoa so với thời gian chỉ định dịch vụ(không áp dụng cho suất ăn)'
|| CHR(13) || CHR(10) || ' - Giá trị 1: Chặn tiếp nhận chuyển khoa.'
|| CHR(13) || CHR(10) || ' - Giá trị 2: Cảnh báo tiếp nhận chuyển khoa.'
|| CHR(13) || CHR(10) || ' - Khác 1,2: Không kiểm tra.',
'01116',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_DEPARTMENT_TRAN.DEPARTMENT_IN_TIME_GREATER_THAN_INSTRUCTION_TIME');
COMMIT;


