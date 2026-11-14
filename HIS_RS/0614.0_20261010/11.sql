INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.RegisterV2.IsAutoChronicPatient',
    '',
    'Có mặc định tích "Mãn tính" ở Tiếp đón 1, Tiếp đón 2 khi tìm bệnh nhân cũ đã là bệnh nhân mãn tính (HIS_PATIENT.IS_CHRONIC = 1) hay không. 1: Không tự động tích (tích mãn tính theo từng đợt điều trị); khác 1 hoặc để trống: tự động tích như hiện tại. Mặc định: tự động tích.',
    '01455',
    'HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterV2'
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.IsAutoChronicPatient'
);
COMMIT;
