-- Dong bo tu SVN Database HIS_RS/0618.0_20261114/49.sql (r13169, nampp, Nov 19)
-- Viec 61142 - KSK lai xe Mau 5 TT 36/2024/TT-BYT (khainq, FE 8e41d3c90 12/11/2026): key an/hien tab Ksk lai xe cu va tab Mau 5.
-- Code da doc key nhung chua co script HIS_CONFIG (DB test HISPRO tao tay, CONFIG_CODE = '1511' lech chuan).
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.IsUseKskDriverForm5',
       '',
       '',
       'Khám sức khỏe lái xe ở màn Nhập thông tin khám sức khỏe.' || CHR(13) || CHR(10) ||
       'Giá trị 1: ẩn tab "Ksk lái xe" cũ, hiện tab "Ksk lái xe (Mẫu 5)" theo Thông tư 36/2024/TT-BYT (in giấy KSK người lái xe Mẫu 5 - Mps000524).' || CHR(13) || CHR(10) ||
       'Để trống/giá trị khác: như cũ (hiện tab "Ksk lái xe" cũ, ẩn tab Mẫu 5).',
       '01514',
       'HIS.Desktop.Plugins.EnterKskInfomantionVer2',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.IsUseKskDriverForm5');
COMMIT;
