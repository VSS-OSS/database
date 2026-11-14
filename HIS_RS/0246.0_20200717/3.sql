WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) 
VALUES ('MOS.HIS_CARE_SUM.ALLOW_UPDATING_AFTER_LOCKING_TREATMENT', '0', '1: Cho phép thêm/sửa/xóa thông tin chăm sóc sau khi hồ sơ đã khóa. 0: Không cho phép', 'HIS.Desktop.Plugins.HisCareSum');

COMMIT;