INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ReturnMicrobiologicalResults__PreviewResultAfterReturn', '',
'Bật/tắt tự mở xem trước "Phiếu kết quả xét nghiệm" sau khi trả kết quả toàn phần. Mặc định TẮT → an toàn đa viện (chỉ khai báo/bật cho BV HAGL, viện khác không ảnh hưởng)'|| CHR(13) || CHR(10) ||
'1 = bật tự động preview / khác 1 = giữ nguyên hành vi hiện tại', '01329',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ReturnMicrobiologicalResults__PreviewResultAfterReturn');
COMMIT;