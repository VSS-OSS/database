-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/5.sql (r13191, dieplv1, Dec 05)
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.IsKeepImpVatWhenAutoRoundExpPrice', '',
'Giữ VAT trong chính sách giá khi làm tròn giá bán ở màn Nhập thuốc vật tư. Chỉ có tác dụng khi cấu hình 00586 (HIS.Desktop.Plugins.ImpMestCreate.AutoRoundExpPriceOption) = 1, 2 hoặc 3.' || CHR(13) || CHR(10) ||
'1: Chính sách giá tự sinh khi nhập thuốc/vật tư lấy VAT theo VAT của dòng nhập; Giá sau VAT = Giá bán đã làm tròn; Giá = Giá bán / (1 + VAT). Màn Chính sách giá thuốc/vật tư hiện thêm ô Giá sau VAT để sửa, Giá tự tính lùi.' || CHR(13) || CHR(10) ||
'Khác 1 (mặc định): giữ nguyên như hiện nay (VAT = 0, Giá = Giá bán đã làm tròn).', '01517', 'HIS.Desktop.Plugins.ImpMestCreate,HIS.Desktop.Plugins.HisMedicinePaty,HIS.Desktop.Plugins.HisMaterialPaty'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.IsKeepImpVatWhenAutoRoundExpPrice');
COMMIT;
