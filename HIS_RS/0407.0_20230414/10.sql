INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.DepositInfo', '', 
'Cấu hình thông phòng thu ngân, thu ngân, sổ hóa đơn sử dụng khi tạm ứng.'|| CHR(13) || CHR(10) ||
'<Mã phòng thu ngân>|<tên đăng nhập> - <họ tên>|<Mã sổ biên lai/Hóa đơn>', '01045',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.DepositInfo');

update his_config set KEY = 'HIS.Desktop.Plugins.PaymentQrCode.BillInfo'
where key = 'HIS.Desktop.Plugins.Bordereau.QRCode.BillInfo';

