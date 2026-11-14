INSERT INTO HIS_CONFIG (KEY,DESCRIPTION, DEFAULT_VALUE, module_links) VALUES ('XML.EXPORT.4210.T_NGUONKHAC_OPTION','Tùy chọn hiển thị các dịch vụ/thuốc/vật tư có nguồn khác chi trả 100% vào XML4210 hay không'  || CHR(13) || CHR(10) ||
'- 1: Không hiển thị'  || CHR(13) || CHR(10) ||
'- 2: Có hiển thị', '1','HIS.Desktop.Plugins.ExportXmlQD4210');

commit;