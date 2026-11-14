UPDATE EMR_CONFIG SET
DESCRIPTION = 'Cấu hình sử dụng thư viện in văn bản. Giá trị 1: In thư viện của Apose pdf. Giá trị 0: In thư viện của Devexpress.',
DEFAULT_VALUE = '1'
WHERE 
KEY = 'EMR.EMR_SIGN.PRINT_LIBIARY_OPTION';

COMMIT;