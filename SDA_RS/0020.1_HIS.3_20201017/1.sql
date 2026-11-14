WHENEVER SQLERROR EXIT FAILURE

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__HIS_DESKTOP__ELECTRONIC_BILL__ACCOUNT__BKAV', null, 'string', null, '<Tài khoản>|<Mật khẩu> . Thông tin tài khoản hệ thống hóa đơn điện tử BKAV do nhà cung cấp cho mỗi thu ngân');

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__HIS_DESKTOP__ELECTRONIC_BILL__ACCOUNT__VIETEL', null, 'string', null, '<Tài khoản>|<Mật khẩu> . Thông tin tài khoản hệ thống hóa đơn điện tử VIETEL do nhà cung cấp cho mỗi thu ngân');

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, VALUE_TYPE, VALUE_ALLOW_IN, DESCRIPTION) VALUES ('CONFIG_KEY__HIS_DESKTOP__ELECTRONIC_BILL__ACCOUNT__VNPT', null, 'string', null, '<Tài khoản>|<Mật khẩu> . Thông tin tài khoản hệ thống hóa đơn điện tử VNPT do nhà cung cấp cho mỗi thu ngân');

commit;
