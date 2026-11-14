INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.ShowServerTimeByDefault', '', 
'Hiển thị mặc định thời gian theo thời gian máy chủ hay không (áp dụng cho các chức năng “Chỉ định dịch vụ”, “Kê đơn”, “Kê tủ trực”, “Thanh toán”, “Tạm ứng”, “Hoàn ứng”)'|| CHR(13) || CHR(10) ||
'- 1: Sử dụng thời gian của máy chủ.' || CHR(13) || CHR(10) ||
'- Khác 1: Sử dụng thời gian của máy trạm', '01034',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.ShowServerTimeByDefaultn');