INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_TREATMENT.EMERGENCY_CLASSIFY_COLUMN',
    '',
    'Hien thi muc phan loai cap cuu thanh COT TRANG THAI rieng (man Phong xu ly) va NHAN MAU tren tieu de nhom (man Danh sach y lenh), bo to mau chu ca dong. 1: Bat; Khac 1 hoac khong khai bao: giu nguyen cach hien thi cu',
    '01378',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.EMERGENCY_CLASSIFY_COLUMN'
);

COMMIT;