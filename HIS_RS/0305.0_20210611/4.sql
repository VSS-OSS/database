INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('XML.EXPORT.4210.XML3.NGAY_YL_OPTION','1','Cấu hình lấy thông tin ở trường NGAY_YL ở XML3 đối với công khám khi xuất XML4210' || CHR(13) || CHR(10) ||
'1: Lấy thời gian chỉ định' || CHR(13) || CHR(10) ||
'2: Lấy theo thời gian bắt đầu xử lý khám',',HIS.Desktop.Plugins.TreatmentFinish,');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.CHECK_HEIN_CARD.BHXH__ADDRESS__OPTION','','Cấu hình cách kiểm tra thông tuyến' || CHR(13) || CHR(10) ||
'1: Cấu trúc viện cần thơ' || CHR(13) || CHR(10) ||
'Khác 1: Cấu trúc BHXH',',HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterV2,');

COMMIT;