UPDATE "SDA_RS"."SDA_CONFIG_APP" SET DESCRIPTION = 'Thời gian chạy tiến trình đo dung lượng sử dụng RAM và các lệnh giải phóng bộ nhớ' WHERE KEY = 'CONFIG_KEY__HIS_DESKTOP__TIME_LOG_ACTION';

INSERT INTO "SDA_RS"."SDA_CONFIG_APP" (KEY, DEFAULT_VALUE, DESCRIPTION, APP_CODE) VALUES ('HIS.Desktop.DisposeAfterProcessAndClose', '', 'Cấu hình bật tắt chế độ tối ưu bộ nhớ phần mềm.'|| CHR(13) || CHR(10) ||
'- 1: Chế độ tối ưu cao' || CHR(13) || CHR(10) ||
'- Giá trị khác 1: Chế độ tối ưu cơ bản'
, 'HIS');

commit;