INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION, module_links) 
VALUES ('MOS.PACS.REQUEST_USER_INFO.OPTION','1','Tùy chọn thông tin bác sỹ chỉ định gửi sang hệ thống PACS trong bản tin HL7 (ORC12)' || CHR(13) || CHR(10) ||
'- 1: Gửi thông tin là số chứng chỉ hành nghề của bác sỹ' || CHR(13) || CHR(10) ||
'- 2: Gửi thông tin là tài khoản đăng nhập và họ tên của bác sỹ','HIS.Desktop.Plugins.AssignService');

commit;