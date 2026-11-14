INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT '	MOS.HOC_3176.IS_AUTO_SYNC_CHECKIN', '',
'Tự động gửi bản tin trạng thái KCB (check-in) khi tiếp đón lên Trung tâm điều hành y tế theo QĐ 3176.' || CHR(13) || CHR(10) ||
'1 - Bật' || CHR(13) || CHR(10) ||
'Khác 1- Tắt',
'01391',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = '	MOS.HOC_3176.IS_AUTO_SYNC_CHECKIN');