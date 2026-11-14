INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION, MODULE_LINKS) 
VALUES ('XML.EXPORT.4210.XML3.MA_BAC_SI_EXAM_OPTION','','Cấu hình thông tin hiển thị mã bác sĩ của dịch vụ khám thêm trong xml3' || CHR(13) || CHR(10) ||
'- 1: 1: BS chỉ định;BS thực hiện' || CHR(13) || CHR(10) ||
'- Khác 1: BS thực hiện',',HIS.Desktop.Plugins.ExportXmlQD4210,HIS.Desktop.Plugins.Xml4210Collinear,');

COMMIT;
