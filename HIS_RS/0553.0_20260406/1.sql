INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.HisCheckBeforeTransfusionBlood.BloodHarmonyTestIndex', '',
'Cấu hình các mã chỉ số xét nghiệm hòa hợp máu để lấy kết quả xét nghiệm lên chức năng Kiểm tra truyền máu.'|| CHR(13) || CHR(10) ||
' - Khai báo các mã chỉ số xét nghiệm túi máu;các mã chỉ số xét nghiệm môi trường muối;các mã chỉ số xét nghiệm anti globulin.' || CHR(13) || CHR(10) ||
' - Giữa các chỉ số cùng loại ngăn cách bởi dấu |' || CHR(13) || CHR(10) ||
' - Ví dụ XN001|XN002;XN011|XN012;XN101|XN', '01276',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisCheckBeforeTransfusionBlood.BloodHarmonyTestIndex');
COMMIT;