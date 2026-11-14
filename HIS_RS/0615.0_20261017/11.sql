INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.IsIgnoreEditingImpMestWhenCheckDocument', null,
'Kiểm tra trùng số chứng từ khi sửa phiếu.' || CHR(13) || CHR(10) ||
'- 1: Bật. khi kiểm tra trùng số chứng từ, hệ thống bỏ qua phiếu đang sửa và chỉ so với các phiếu khác.' || CHR(13) || CHR(10) ||
'- 0 hoặc rỗng: giữ nguyên hành vi hiện tại.', '01467', 'HIS.Desktop.Plugins.ImpMestCreate'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.IsIgnoreEditingImpMestWhenCheckDocument');

COMMIT;