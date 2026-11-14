INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RequestDeposit.MinimumDepositAmount', '', 
'Cấu hình số tiền tối thiểu để tạo yêu cầu tạm ứng và thực hiện tạm ứng. Nhập số tiền tối thiểu ví dụ 100000' 
, '01217',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RequestDeposit.MinimumDepositAmount');
COMMIT;