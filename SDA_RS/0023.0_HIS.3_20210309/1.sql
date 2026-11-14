WHENEVER SQLERROR EXIT FAILURE

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__MODULE_SERVICE_EXECUTE__AUTO_SELECT_IMAGE_CAPTURE', null, 'string', null, 'Cấu hình tự động chọn ảnh khi chụp từ camera hay không'|| CHR(13) || CHR(10) || 
'- 1: Tự động chọn ảnh khi chụp từ camera.');
commit;
