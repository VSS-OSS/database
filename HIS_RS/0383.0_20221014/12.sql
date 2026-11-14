INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE, MODULE_LINKS) VALUES ('HIS.DESKTOP.HIS_MACHINE.MAX_SERVICE_PER_DAY.PATIENT_TYPE_OPTION',
'Cấu hình kiểm tra cảnh báo số lượng máy xử lý theo đối tượng.'|| CHR(13) || CHR(10) ||
'-  1: kiểm tra theo đối tượng BHYT'  || CHR(13) || CHR(10) ||
'- Khác 1: Kiểm tra theo tất cả đối tượng.',1002,'HIS.Desktop.Plugins.ExecuteRoom,HIS.Desktop.Plugins.ServiceExecute,HIS.Desktop.Plugins.TestServiceReqExcute,HIS.Desktop.Plugins.ConnectionTest' );