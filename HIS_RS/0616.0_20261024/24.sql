INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TrackingCreate.BedAnticipateByDate', null,
'Hiển thị giường dự trù trên tờ điều trị đối với giường chỉ định có ngày thực hiện sau ngày chỉ định'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng' || CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng','01460','HIS.Desktop.Plugins.TrackingCreate'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TrackingCreate.BedAnticipateByDate');
COMMIT;