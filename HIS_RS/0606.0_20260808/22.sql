INSERT INTO HIS_CONFIG
(
    KEY,
    DEFAULT_VALUE,
    DESCRIPTION,
    CONFIG_CODE,
    MODULE_LINKS
)
SELECT
    'MOS.HIS_TREATMENT.IS_BLOCK_APPOINTMENT_WHEN_OUT_PATIENT_MEDI_RECORD_OVER_ONE_YEAR',
    '',
    'Chặn hẹn khám khi bệnh án ngoại trú đã quá 1 năm. Mặc định TẮT, viện không khai báo giữ nguyên hành vi hiện tại và không phát sinh truy vấn nào'
    || CHR(13) || CHR(10) ||
    ' - 1: Áp dụng'
    || CHR(13) || CHR(10) ||
    ' - Khác 1: Không áp dụng (mặc định)',
    '01367',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_TREATMENT.IS_BLOCK_APPOINTMENT_WHEN_OUT_PATIENT_MEDI_RECORD_OVER_ONE_YEAR'
);
COMMIT;