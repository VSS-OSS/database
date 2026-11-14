INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ServiceExecute.IsRequiredEkip', '', 
'Cấu hình bắt buộc nhập kíp thực hiện tại chức năng xử lý dịch vụ'
|| CHR(13) || CHR(10) || ' - 1: Bắt buộc'
|| CHR(13) || CHR(10) || ' - Khác 1: Không bắt buộc'
,
'01131',
'HIS.Desktop.Plugins.ServiceExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ServiceExecute.IsRequiredEkip');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.NGUOI_THUC_HIEN_OPTION', '8,18', 
'Cấu hình khai báo nhóm dịch vụ BHYT khi tạo dữ liệu XML3 NGUOI_THUC_HIEN chỉ lấy theo các tài khoản thuộc kíp thực hiện.'
|| CHR(13) || CHR(10) || ' Khai báo Mã BHYT quy định của nhóm thiết lập tại Nhóm dịch vụ BHYT và giữa các nhóm ngăn cách nhau bởi dấu ,'
,
'01132',
'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.NGUOI_THUC_HIEN_OPTION');
COMMIT;