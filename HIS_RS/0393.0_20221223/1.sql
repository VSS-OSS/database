INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE) SELECT 
'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredEmotionlessMethodOption','Tùy chọn bắt buộc nhập "Vô cảm" trong màn hình "Xử lý phẫu thuật, thủ thuật"'  || CHR(13) || CHR(10) || 
'- 1: Chỉ bắt buộc nhập "Vô cảm" với dịch vụ loại "Phẫu thuật"' || CHR(13) || CHR(10) ||
'- 2: Chỉ bắt buộc nhập "Vô cảm" với dịch vụ loại "Phẫu thuật" và cảnh báo với dịch vụ loại “Thủ thuật”' || CHR(13) || CHR(10) ||
'- Khác 1,2: Không bắt buộc nhập "Vô cảm"','01020' 
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredEmotionlessMethodOption');