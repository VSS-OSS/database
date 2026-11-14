INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.AI.SuggestAssignServicesInfo', '', 
'Bổ sung cấu hình hệ thống gợi ý chỉ định bằng AI'|| CHR(13) || CHR(10) ||
'Ví dụ: https://aitest.onelink.vn/api/v1/suggest_ai/suggest_assignservices', '01167',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.AI.SuggestAssignServicesInfo');

COMMIT;

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.AI.SuggestPrescriptionsInfo', '', 
'Bổ sung cấu hình hệ thống gợi ý kê đơn bằng AI'|| CHR(13) || CHR(10) ||
'https://aitest.onelink.vn/api/v1/suggest_ai/suggest_prescriptions', '01166',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.AI.SuggestPrescriptionsInfo');

COMMIT;