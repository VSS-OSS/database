INSERT INTO HIS_CONFIG(KEY,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Library.Telemedicine.ConnectionInfo','Cấu hình thông tin kết nối hệ thống TMP - Telemedicine. Cấu hinh khai báo có dạng <địa chỉ>|<tài khoản>|<mật khẩu>','HIS.Desktop.Plugins.DebateDiagnostic,HIS.Desktop.Plugins.Debate');

INSERT INTO HIS_CONFIG(KEY,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.ALLOW_ASSIGN_OXYGEN',
'Cấu hình cho phép chỉ định dịch vụ thuốc là Oxy' || CHR(13) || CHR(10) ||
'- 1: cho phép.' || CHR(13) || CHR(10) ||
'- Khác 1: không cho phép',
'HIS.Desktop.Plugins.AssignService');

COMMIT;