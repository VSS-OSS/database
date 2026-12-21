INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_EXP_MEST.AGGR_SPLIT_HOME_PRES', '0',
'Tách đơn điều trị ra viện (đơn mang về) khi tổng hợp phiếu lĩnh.' || CHR(13) || CHR(10) ||
'1: Đơn mang về được tách ra phiếu lĩnh riêng theo từng hồ sơ điều trị, phiếu lĩnh được đánh dấu là đơn mang về.' || CHR(13) || CHR(10) ||
'Khác 1: Gom đơn mang về chung với đơn điều trị như cũ.',
'01508', 'HIS.Desktop.Plugins.ExpMestAggregate'
FROM DUAL -- giu FROM DUAL, khong doi thanh FROM HIS_CONFIG
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_EXP_MEST.AGGR_SPLIT_HOME_PRES');
COMMIT;
