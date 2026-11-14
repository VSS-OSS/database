INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.IS_AUTO_APPROVE_HEIN_ON_STORE', '0',
'Khi đánh dấu Đạt một hồ sơ BHYT → tự động Duyệt bên chức năng Duyệt hồ sơ BHYT (tạo giám định + khóa)'|| CHR(13) || CHR(10) ||
'1: Có — Đạt hồ sơ BHYT → tự động giám định + khóa (IS_LOCK_HEIN=1)' || CHR(13) || CHR(10) ||
'0: Không — Đạt không tự động; Giám định BHYT làm thủ công; thu ngân yêu cầu IS_LOCK_HEIN=1 cho hồ sơ BHYT', '01322',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.IS_AUTO_APPROVE_HEIN_ON_STORE');
COMMIT;