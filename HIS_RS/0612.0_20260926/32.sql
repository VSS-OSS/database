INSERT INTO HIS_CONFIG
    (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.EXP_MEST.QUICK_EXPORT_FLOW_OPTION',
       NULL,
       '0',
       'Luong phat thuoc nhanh (Danh sach xuat, Chi tiet xuat, Chi tiet phieu linh): F5 ve o Ma dieu tri, tu mo chi tiet khi con 1 phieu, tu dong man chi tiet sau thuc xuat. 1-Bat, khac 1-Tat.',
        '01428',
       'HIS.Desktop.Plugins.HisExportMestMedicine,HIS.Desktop.Plugins.ExpMestViewDetail,HIS.Desktop.Plugins.AggrExpMestDetail'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.EXP_MEST.QUICK_EXPORT_FLOW_OPTION');
COMMIT;