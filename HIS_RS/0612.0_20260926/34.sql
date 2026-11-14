INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescriptionCLS.AutoClose',
       '',
       '',
       'Cấu hình tự động đóng màn Kê đơn CLS / Tủ trực sau khi lưu thành công'
        || CHR(13) || CHR(10) || '1: Sau khi Lưu (hoặc Lưu và in) thành công thì tự động đóng form'
        || CHR(13) || CHR(10) || '0 / rỗng / khác 1: Giữ form mở sau khi lưu như hiện tại',
        '01430',
       'HIS.Desktop.Plugins.AssignPrescriptionCLS'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionCLS.AutoClose');
COMMIT;