WHENEVER SQLERROR EXIT FAILURE

DROP TRIGGER "HIS_RS"."HIS_SERVICE_REQ_13";

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_SERE_SERV.IS_USING_BED_TEMP', '0', '1: Có sử dụng cơ chế giường tạm tính. Khi bật tính năng này, hệ thống sẽ tạm tính chi phí tiền giường ngay khi người dùng gán giường cho BN mà chưa nhập thời gian kết thúc, khi đó cho phép cảnh báo nợ viện phí mà không cần phải chốt giường hàng ngày');