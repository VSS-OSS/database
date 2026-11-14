INSERT INTO HIS_CONFIG
(ID, CONFIG_CODE, "KEY", VALUE, DEFAULT_VALUE, DESCRIPTION, IS_ACTIVE, IS_DELETE, BRANCH_ID)
VALUES
((SELECT NVL(MAX(ID), 0) + 1 FROM HIS_CONFIG),
(SELECT LPAD(TO_CHAR(NVL(MAX(TO_NUMBER(CONFIG_CODE)), 0) + 1), 5, '0')
FROM HIS_CONFIG WHERE REGEXP_LIKE(CONFIG_CODE, '^[0-9]+$')),
'HIS.Desktop.Plugins.ConnectionTest.IsResultLisMachine',
'1',
'0',
'Lấy KQ từ màn hình "Trả kết quả xét nghiệm từ máy" sang "Kết nối xét nghiệm" (1: Có, khác 1: Không)',
1,
0,
NULL);
COMMIT;