INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.AutoCreatePaymentTransactions', '', 
' - Hệ thống tự động tạo giao dịch thanh toán khi xử lý khám kết thúc điều trị (nếu có tạm ứng dịch vụ trước đó thì kết chuyển luôn)'
|| CHR(13) || CHR(10) || ' - Giá trị là mã của đối tượng bn cách nhau bởi dấu ; (VD: 01;02;vp;bhyt.',
'01115',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.AutoCreatePaymentTransactions');
COMMIT;