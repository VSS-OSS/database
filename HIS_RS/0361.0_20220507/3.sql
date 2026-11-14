INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('XML.EXPORT.4210.ADDRESS_OPTION', null, 
'Cấu hình thông tin địa chỉ trong dữ liệu XML1' || CHR(13) || CHR(10) ||
'- 1: Địa chỉ là địa chỉ hành chính của bệnh nhân' || CHR(13) || CHR(10) ||
'Khác 1: Địa chỉ là địa chỉ thẻ BHYT.'
, 'HIS.Desktop.Plugins.ExportXmlQD4210');
COMMIT;