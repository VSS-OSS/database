-- Bat mac dinh tu dong duyet ho so benh an khi chon Dat (key them o 0603.0/22.sql, CONFIG_CODE 01326).
UPDATE HIS_CONFIG
SET    DEFAULT_VALUE = '1'
WHERE  KEY = 'MOS.HIS_TREATMENT.IS_AUTO_APPROVAL_STORE';
COMMIT;
