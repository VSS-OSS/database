WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TransactionRepay.AllowAfterLocking', '0', '1: Cho phép hoàn ứng sau khi duyệt khóa viện phí hay duyệt khóa bảo hiểm. 0: Không cho phép.', 'HIS.Desktop.Plugins.TransactionRepay');