
UPDATE EMR_CONFIG SET
DESCRIPTION = 'Cấu hình địa chỉ hệ thống vietrad.',
VALUE = null
WHERE 
KEY = 'EMR.HSM.VIETRAD.CONFIG';

COMMIT;