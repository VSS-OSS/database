UPDATE HIS_MEDICINE_GROUP SET IS_NUMBERED_TRACKING = 1 WHERE ID <> 8;

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.EhrViewer.LinkAddress', 'Link trang web xem hồ sơ sức khỏe của bệnh nhân.'|| CHR(13) || CHR(10) || 
'Định dạng link là xxx?cardCode=:CardCode trong đó xxx là link web còn cardCode=:CardCode là param truyền vào.'|| CHR(13) || CHR(10) || 
'Ví dụ: http://ybadientu.vn/admin/hssk4210?cardCode=:CardCode.','', 'HIS.Desktop.Plugins.EhrViewer');

COMMIT;