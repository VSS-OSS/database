INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.Library.Bordereau.Mps.PriceCalculationOption', NULL,
'Cách tính tiền Quỹ BHYT / Người bệnh cùng chi trả khi in bảng kê' || CHR(13) || CHR(10) ||
'- 1: Làm tròn thành tiền BHYT từng dòng đến 2 số lẻ, Quỹ BHYT = thành tiền BHYT x mức hưởng (làm tròn 2 số lẻ), Người bệnh cùng chi trả = phần còn lại của dòng. Số tiền khớp cổng giám định BHXH' || CHR(13) || CHR(10) ||
'- Khác 1 hoặc không khai báo: lấy nguyên số tiền đang lưu trên hệ thống như hiện tại' || CHR(13) || CHR(10) ||
'',
'01502', NULL
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Library.Bordereau.Mps.PriceCalculationOption');
COMMIT;