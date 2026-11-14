INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 
'HIS.Desktop.Plugins.Library.ElectronicBill.SODR.BuyerInfoOption',
'',
'Cấu hình cách ánh xạ thông tin người mua khi gửi hóa đơn sang Softdreams (cách kết nối đời mới).' || CHR(13) || CHR(10) ||
'Key == null hoặc giá trị khác 1: Giữ nguyên hành vi hiện tại.' || CHR(13) || CHR(10) ||
'Giá trị: 1 bật cách ánh xạ mới: Họ tên -> dòng Họ tên người mua; Đơn vị -> dòng Tên đơn vị; gửi kèm thông tin định danh.',
'01387',
'HIS.Desktop.Plugins.Library.ElectronicBill'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 
    FROM HIS_CONFIG 
    WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.SODR.BuyerInfoOption'
);

COMMIT;