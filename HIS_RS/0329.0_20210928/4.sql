INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.ServiceExecute.AutoCreatePttt',null,'Cấu hình tự động tạo thông tin xử lý pttt tại màn hình xử lý dịch vụ.'  || CHR(13) || CHR(10) ||
'1: Tự động'  || CHR(13) || CHR(10) ||
'Khác 1: Không tự động','HIS.Desktop.Plugins.ServiceExecute');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.ImpMestCreate.TaxRatioOption',null,'Cấu hình hiển thị thông tin thuế xuất khi nhập thuốc vật tư.'  || CHR(13) || CHR(10) ||
'1: Hiển thị'  || CHR(13) || CHR(10) ||
'Khác 1: Không hiển thị','HIS.Desktop.Plugins.ImpMestCreate');

commit;