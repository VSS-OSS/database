INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.CONG_MUA_SAM.TIMEOUT_SECONDS',
       '',
       '30',
       'Tích hợp Cổng mua sắm (việc 58605). Thời gian chờ (giây) mỗi lần HIS gọi Cổng mua sắm. Rỗng hoặc không hợp lệ: 30 giây.',
       '01462',
       '',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CONG_MUA_SAM.TIMEOUT_SECONDS');