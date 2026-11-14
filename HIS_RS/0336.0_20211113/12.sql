INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ServiceExecute.SubclinicalMachineOption', '1', 
'Cấu hình tùy chọn cảnh báo hoặc chặn trong trường hợp xử lý dịch vụ CLS mà chưa nhập thông tin máy' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Cảnh báo' || CHR(13) || CHR(10) ||
'- 2: Chặn không cho phép lưu'
, 'HIS.Desktop.Plugins.ServiceExecute');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERE_SERV.AUTO_SET_EXPEND_FOR_AUTO_EXPEND_PRES_OPTION', '1', 
'Tùy chọn thiết lập hao phí khi tự động kê phiếu thuốc/vật tư tiêu hao khi xử lý (trả kết quả) dịch vụ' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Chỉ tick "Hao phí" trong trường hợp đối tượng thanh toán của dịch vụ là BHYT' || CHR(13) || CHR(10) ||
'- 2: Luôn tick "Hao phí" với mọi đối tượng thanh toán của dịch vụ'
, 'HIS.Desktop.Plugins.ServiceExecute,HIS.Desktop.Plugins.ExecuteRoom');

COMMIT;