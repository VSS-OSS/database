INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_KSK_SYNC.HSSK_AREA_831_CONNECTION_INFO', '',
'Cấu hình hệ thống khai báo thông tin liên thông Khám sức khỏe (QĐ 831) lên Hệ thống Hồ sơ sức khỏe điện tử của SYT.'|| CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng <tài khoản>|<mật khẩu>|<địa chỉ gốc>|<api-login>|<api-push>' || CHR(13) || CHR(10) ||
'Ví dụ: username|password|https://api-hssk.hanoi.gov.vn|/api/v1/resource/authentication/login|/api/v1/medical-record/ksk-lien-thong/kham-suc-khoe', '01335',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_KSK_SYNC.HSSK_AREA_831_CONNECTION_INFO');
COMMIT;