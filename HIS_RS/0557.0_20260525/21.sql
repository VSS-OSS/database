INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION,CONFIG_CODE,MODULE_LINKS)
SELECT'HIS.Desktop.Plugins.ApprovalExamAnesthesia.EMR_FORM_CODES','',
    'Danh sách mã phiếu vỏ bệnh án dùng trong màn hình tiền gây mê.' || CHR(13) || CHR(10) ||
    'Nhiều mã cách nhau bằng dấu |. Ví dụ: KGMTM|PGMTM' || CHR(13) || CHR(10) ||
    'Khi có giá trị: Nút "Phiếu khám tiền gây mê" được enable; nhấn nút sẽ mở popup FromConfig.frmPhieu và hiển thị phiếu theo cấu hình.' || CHR(13) || CHR(10) ||
    'Khi để trống: Nút bị disable, tooltip hiển thị "Chưa cấu hình phiếu khám tiền gây mê".',
    '01296',
    'HIS.Desktop.Plugins.ApprovalExamAnesthesia'
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.ApprovalExamAnesthesia.EMR_FORM_CODES'
);
COMMIT;