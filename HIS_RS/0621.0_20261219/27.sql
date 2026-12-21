INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.ShowKskProDriverTab',
       '',
       '0',
       'Mẫu 06 TT 25/2026 (Giấy KSK định kỳ người hành nghề lái xe ô tô). 1: Hiện tab "Ksk định kỳ lái xe ô tô" tại chức năng Thông tin khám sức khỏe v2 để nhập, lưu, in Mẫu 06. Khác 1 hoặc để trống: không hiện tab.',
       '01506',
       'HIS.Desktop.Plugins.EnterKskInfomantionVer2',
       1
  FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.ShowKskProDriverTab');

COMMIT;