-- Dong bo tu SVN Database HIS_RS/0618.0_20261114/39.sql (r13156, dieplv1, Nov 14)
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.MediStockSummary.IsShowChemicalOption', '0',
'Màn Tồn kho: hiện thêm lựa chọn "Hóa chất" (cạnh Thuốc / Vật tư / Máu) để xem riêng các loại vật tư có đánh dấu "Là hóa chất" trong danh mục loại vật tư; lọc hạn sử dụng, tô màu, xuất Excel, in như Vật tư.' || CHR(13) || CHR(10) ||
'Lựa chọn Vật tư không thay đổi (vẫn gồm cả hóa chất). Đổi giá trị xong cần nạp lại cấu hình ở máy trạm (đăng nhập lại hoặc cập nhật cache).' || CHR(13) || CHR(10) ||
'1 = bật; khác 1 hoặc để trống = tắt (mặc định)',
(SELECT LPAD(NVL(MAX(TO_NUMBER(CONFIG_CODE)), 0) + 1, 5, '0')
   FROM HIS_CONFIG
  WHERE REGEXP_LIKE(CONFIG_CODE, '^[0-9]+$')),
'HIS.Desktop.Plugins.MediStockSummary'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.MediStockSummary.IsShowChemicalOption');
COMMIT;
