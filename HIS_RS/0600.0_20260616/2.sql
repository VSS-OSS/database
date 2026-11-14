INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.BHYT.OUTPATIENT_WRONG_ROUTE_RATIO_ND188', '100|50',
'Cấu hình % mức hưởng BHYT ngoại trú khám không đúng tuyến theo NĐ 188:' || CHR(13) || CHR(10) ||
'Định dạng: {% nhóm 100%}|{% nhóm 50%} (2 giá trị ngăn cách bởi dấu |)' || CHR(13) || CHR(10) ||
'Vế 1: % mức hưởng nhóm "đủ điều kiện 100%" (khoản 1)' || CHR(13) || CHR(10) ||
'Vế 2: % mức hưởng nhóm "50%" (khoản 2/3/4)' || CHR(13) || CHR(10) ||
'Mỗi vế là số 0-100; có thể đặt riêng theo viện qua BRANCH_ID',
'01312', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.BHYT.OUTPATIENT_WRONG_ROUTE_RATIO_ND188');
COMMIT;