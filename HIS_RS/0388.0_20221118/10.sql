INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS, CONFIG_CODE) 
select 'MOS.EPAYMENT.KIOSK_PAYMENT_OPTION', '0', 
'Tùy chọn bật tính năng thanh toán điện tử tại chức năng Ki-ốt'|| CHR(13) || CHR(10)|| CHR(13) || CHR(10) ||
'- 1: Cho phép tự động thanh toán nếu đối tượng bệnh nhân không phải là BHYT, có sử dụng thẻ khám chữa bệnh thông minh và tài khoản thẻ có đủ số dư' || CHR(13) || CHR(10)||
'- Khác 1: Không hỗ trợ thanh toán điện tử' || CHR(13) || CHR(10)
, 'HIS.Desktop.Plugins.RegisterExamKiosk', '1012'
from dual 
where not exists (select 1 from his_config where key = 'MOS.EPAYMENT.KIOSK_PAYMENT_OPTION');
