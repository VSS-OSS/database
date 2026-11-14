INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.RegisterV2.WarningOverMonthsTransfer', '',
'Mô tả: Nhập số tháng cảnh báo vượt quá thời gian vào chương trình với bệnh nhân tham gia chương trình khi tiếp đón', '01229',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.WarningOverMonthsTransfer');
COMMIT;