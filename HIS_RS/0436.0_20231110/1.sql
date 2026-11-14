INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'XML.EXPORT.XML4.ADD_DATA_OPTION', '', 
'Cấu hình bổ sung dịch vụ hiển thị tại XML 4'|| CHR(13) || CHR(10) ||
'Giá trị 1: Bổ sung dịch vụ có loại dịch vụ là nội soi và loại dịch vụ BHYT là thủ thuật.' || CHR(13) || CHR(10) ||
'Khác 1: Không bổ sung.', '01075',  'HIS.Desktop.Plugins.ExportXmlQD4210'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'XML.EXPORT.XML4.ADD_DATA_OPTION');
