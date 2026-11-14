
INSERT INTO SDA_CONFIG_APP (KEY, DEFAULT_VALUE, VALUE_TYPE, APP_CODE, DESCRIPTION)
SELECT 'consultationExpirationDays','15','int','HSK','Số ngày được phép tư vấn sau khám kể từ khi kết thúc khám'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SDA_CONFIG_APP A WHERE A.APP_CODE = 'HSK' AND A.KEY = 'consultationExpirationDays');

INSERT INTO SDA_CONFIG_APP (KEY, DEFAULT_VALUE, VALUE_TYPE, APP_CODE, DESCRIPTION)
SELECT 'consultationExpirationDays','15','int','TVK','Số ngày được phép tư vấn sau khám kể từ khi kết thúc khám'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SDA_CONFIG_APP A WHERE A.APP_CODE = 'TVK' AND A.KEY = 'consultationExpirationDays');
COMMIT;