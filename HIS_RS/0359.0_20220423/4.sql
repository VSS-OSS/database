INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('XML.EXPORT.4210.TT_THAU.QD5937_OPTION', null, 
'Cấu hình áp dung thông tin thầu theo quyết định 5937' || CHR(13) || CHR(10) || 
'- 1: Áp dụng cho XML 3'|| CHR(13) || CHR(10) || 
'- Khác 1: không áp dụng', 'HIS.Desktop.Plugins.ExportXmlQD4210');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.GENERATE_STORE_BORDEREAU_CODE_WHEN_LOCK_HEIN', null, 
'Cấu hình sinh số lưu trữ bảng kê khi khóa bảo hiểm.' || CHR(13) || CHR(10) || 
'- 1: tự động sinh số khi khóa tự động hoặc không điền số.'|| CHR(13) || CHR(10) || 
'- Khác 1: không sinh số.', 'HIS.Desktop.Plugins.InsuranceExpertise');

COMMIT;