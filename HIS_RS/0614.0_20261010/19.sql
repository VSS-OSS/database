INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.Desktop.Plugins.Hospitalize.HeinPatientTypeCodeByCurrentCodeOption',
'',
'Mã đối tượng KCB khi nhập viện tại tab Xử trí khám tính theo luật cố định, không xét danh mục Đối tượng KCB.' || CHR(13) || CHR(10) ||
'1 - có: tích Cấp cứu => 2; mã hiện tại 1.12 và diện điều trị Nội trú/Nội trú ban ngày => 1.15; còn lại giữ nguyên mã hiện tại' || CHR(13) || CHR(10) ||
'Khác 1 - không: tính theo danh mục Đối tượng KCB',
'01459',
'HIS.Desktop.Plugins.ExamServiceReqExecute'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.Hospitalize.HeinPatientTypeCodeByCurrentCodeOption'
);