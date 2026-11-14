WHENEVER SQLERROR EXIT FAILURE

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__HIS_DESKTOP__CHANGE_ETHNIC', 0, 'string', null, 'Cấu hình thay đổi trường dân tộc'|| CHR(13) || CHR(10) || 
'- Khác 0: Đưa trường dân tộc lên sau trường nghề nghiệp');
commit;
