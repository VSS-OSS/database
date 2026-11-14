WHENEVER SQLERROR EXIT FAILURE

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__HIS_DESKTOP__CONTACT_DRUGSTORE__ACCOUNT', null, 'string', null, 'Cấu hình tài khoản liên thông cổng dược quốc gia.'|| CHR(13) || CHR(10) || 
'Dữ liệu cấu hình theo định dạng sau: {"Loginname":"<tên đăng nhập>","Password":"<mật khẩu>","MaCoSo":"<Mã cơ sở>"}');
commit;
