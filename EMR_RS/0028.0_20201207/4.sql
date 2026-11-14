WHENEVER SQLERROR EXIT FAILURE

INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('EMR.INTERGRATE_SYS_BASE_URI','','Địa chỉ uri của service tích hợp update trạng thái văn bản của HIS1. Vd: http://192.168.1.251:7654/');
INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('EMR.INTERGRATE_SYS_API','','Link api tích hợp update trạng thái văn bản của HIS1. Vd: /api/docuemnt/update_sign_result');

COMMIT;



