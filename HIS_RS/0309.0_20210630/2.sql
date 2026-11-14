INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.TrackingCreate.UpdateTreatmentIcd','0','Có lấy ICD tờ điều trị cập nhật vào hồ sơ điều trị không: '  || CHR(13) || CHR(10) ||
'- 1: Có '  || CHR(13) || CHR(10) ||
'- Khác 1: Không.','HIS.Desktop.Plugins.TrackingCreate');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Transaction.RoundPriceBase','0','Cấu hình giá trị cơ sở phục vụ làm tròn khi giao dịch.'  || CHR(13) || CHR(10) ||
'VD: Nếu giá trị cơ sở là 400, thì:'  || CHR(13) || CHR(10) ||
'- Khi người dùng nhập số tiền là 11300 sẽ làm tròn xuống 11000 '  || CHR(13) || CHR(10) ||
'- Khi nhập số tiền là 11400 sẽ làm tròn thành 12000','HIS.Desktop.Plugins.ExpMestSaleCreate');