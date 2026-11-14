INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.IsCheckSubIcdExceedLimit.IcdSubMaxCount', '',
'Cấu hình bổ sung cho IsCheckSubIcdExceedLimit: khai báo ngưỡng tối đa số mã ICD phụ. Khi số ICD phụ vượt ngưỡng, hệ thống chặn hoặc cảnh báo tùy theo giá trị IsCheckSubIcdExceedLimit. Để trống = ngưỡng mặc định 12. Giá trị hợp lệ: số nguyên dương.', '01290',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.IsCheckSubIcdExceedLimit.IcdSubMaxCount');
COMMIT;