INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.BrowseExportTicket.IsNotAllowEditBloodInformation',
'Cấu hình không cho phép sửa thông tin máu tại màn hình duyệt máu' || CHR(13) || CHR(10) ||
'1 - Không cho phép sửa' || CHR(13) || CHR(10) ||
'Khác 1 - Cho phép sửa');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignService.AssignBedServiceWithBedInfo',
'Chỉ định dịch vụ giường có kèm thông tin giường hay không' || CHR(13) || CHR(10) ||
'- 1 - Khi chỉ định giường trong buồng bệnh có kiểm tra thông tin giường' || CHR(13) || CHR(10) ||
'- Khác 1 - Không kiểm tra thông tin giường');

COMMIT;