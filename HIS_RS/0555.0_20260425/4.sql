INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.EMERGENCY_CLASSIFY', '0',
'1 = Bật tính năng phân loại cấp cứu (hiển thị combobox, lưu field, sync EMR).' || CHR(13) || CHR(10) ||
'0/NULL = Tắt (backward compatible, viện không dùng không ảnh hưởng)
', '01281',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.EMERGENCY_CLASSIFY');
COMMIT;