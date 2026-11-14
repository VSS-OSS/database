
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) SELECT 'HIS.Desktop.Plugins.Library.ElectronicBill.DetailInfoOption', '', 'Cấu hình ẩn, hiện các thông tin thuộc chi tiết dịch vụ nếu có.' || CHR(13) || CHR(10) ||
'<đơn vị tinh>|<số lượng>|<đơn giá>' || CHR(13) || CHR(10) ||
'đơn vị tinh: 1- ẩn đơn vị tính; khác 1: hiển thị' || CHR(13) || CHR(10) ||
'số lương: 1- ẩn số lượng; khác 1: hiển thị.' || CHR(13) || CHR(10) ||
'đơn giá: 1- ẩn cột đơn giá; khác 1: hiển thị.' || CHR(13) || CHR(10) ||
'VD cấu hình ẩn tất cả: 1|1|1'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.DetailInfoOption');

COMMIT;