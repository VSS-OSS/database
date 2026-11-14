UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình mã các dịch vụ cha (cách nhau bằng dấu ,) được in cùng nhóm khi In kết quả tách theo nhóm ở màn hình "Kết nối xét nghiệm" và màn hình “Kết quả xét nghiệm”',
                        MODULE_LINKS = 'HIS.Desktop.Plugins.ConnectionTest, HIS.Desktop.Plugins.SereServTein'
WHERE KEY = 'HIS.DESKTOP.PRINT_TEST_RESULT.PARENT_SERVICE_CODE.GROUP';