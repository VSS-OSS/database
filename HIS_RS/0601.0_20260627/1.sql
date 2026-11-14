INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERE_SERV.AllowEditWhenHasAttachedService', '',
'Danh sách mã loại dịch vụ (SERVICE_TYPE_CODE) được phép sửa chỉ định khi dịch vụ chính còn dịch vụ đi kèm, phân tách bằng dấu phẩy (VD: PT,TT,SA,CDHA).' || CHR(13) || CHR(10) ||
'Để trống = tắt (giữ chặn như cũ).' || CHR(13) || CHR(10) ||
'PT: dịch vụ đi kèm chuyển sang dịch vụ chính mới; loại khác (TT/SA/CĐHA/XN...): dịch vụ đi kèm trở thành dịch vụ đơn.' || CHR(13) || CHR(10) ||
'Chặn nếu dịch vụ đi kèm thuộc gói dịch vụ (PACKAGE_ID).', '01314', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.AllowEditWhenHasAttachedService');
COMMIT;