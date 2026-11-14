INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.THOI_GIAN_QT_OPTION', '', 
' - Tùy chọn thời gian quyết toán (NAM_QT, THANG_QT) trong XML 130'
|| CHR(13) || CHR(10) || ' - Giá trị 1: Lấy theo thời gian kết thúc điều trị.'
|| CHR(13) || CHR(10) || ' - Giá trị 2: Lấy theo thời gian hiện tại(thời điểm tạo/gửi).'
|| CHR(13) || CHR(10) || ' - Khác 1, 2: Lấy theo thời gian duyệt BHYT, nếu không có thì lấy theo kết thúc điều trị.',
'01117',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.THOI_GIAN_QT_OPTION');
COMMIT;


