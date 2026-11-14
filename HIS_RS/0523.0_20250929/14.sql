INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.UI.AdjustForTwoIdDevice', '',
'Mô tả: Bổ sung nút “Quẹt CCCD” nếu có tích hợp thiết bị nhận diện khuôn mặt 2ID"' || CHR(13) || CHR(10) ||
'1:Có ' || CHR(13) || CHR(10) ||
'khác 1: không', '01195', ''
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM HIS_CONFIG 
    WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.UI.AdjustForTwoIdDevice'
);
COMMIT;
