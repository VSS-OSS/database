INSERT INTO HIS_ROOM_TYPE_MODULE(MODULE_LINK,ROOM_TYPE_ID) VALUES ('HIS.Desktop.Plugins.HisExpMestLaboratory', (SELECT ID FROM HIS_ROOM_TYPE WHERE ROOM_TYPE_CODE = 'XL'));

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.FormMedicalRecord.IsHideCoverTypeWhenAfterCreate', 'Tùy chọn ẩn menu chọn loại Vỏ bệnh án.'|| CHR(13) || CHR(10) || 
'- 1: Ẩn trong trường hợp hồ sơ đã có loại Vỏ bệnh án.'|| CHR(13) || CHR(10) || 
'- 0: Không ẩn.'|| CHR(13) || CHR(10) || 
'- Mặc định 0','0', NULL);

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.ServiceExecute.IsRequiredConclude','0','1: Bắt buộc nhập thông tin kết luận trong màn hình nhập thông tin CLS ở chức năng Xử lý dịch vụ','HIS.Desktop.Plugins.ServiceExecute');

Commit;