INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ServiceExecute.IsAutoSelectImageByTemplate', null,
'Tự động tích chọn ảnh theo số key ảnh trên mẫu trả kết quả CĐHA.' || CHR(13) || CHR(10) ||
'- 1: Bật. Ảnh thêm vào (chọn từ máy hoặc chụp camera) được tự tích theo thứ tự thêm cho đến khi đủ số key ảnh của mẫu kết quả; tích quá thì cảnh báo "Đã đủ số ảnh theo mẫu kết quả".' || CHR(13) || CHR(10) ||
'- 0 hoặc rỗng: giữ nguyên hành vi hiện tại.', '01480', 'HIS.Desktop.Plugins.ServiceExecute'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ServiceExecute.IsAutoSelectImageByTemplate');

COMMIT;