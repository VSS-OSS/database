UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình khai báo các Mã khoa xử lý sẽ gộp các phiếu chỉ định xét nghiệm phân cách nhau bởi dấu phẩy (,)'
WHERE KEY= 'HIS.Desktop.Plugins.Library.PrintServiceReq.GroupByDepartment';

COMMIT;