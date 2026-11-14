INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'XML.EXPORT.4210.VNEID_OPTION', '', 
'Cấu hinh có bổ sung thông tin đáp ứng QĐ 4026 về hiển thị thông tin trên ứng dụng VNeID'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Bổ sung vào thông tin địa chỉ' || CHR(13) || CHR(10) ||
'- Khác 1: Không bổ sung thông tin.', '01091',  'His.Bhyt.ExportXml'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'XML.EXPORT.4210.VNEID_OPTION');