WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_BRANCH.IS_ISOLATION', '0', '1: Các chi nhánh độc lập nhau về dữ liệu (không cho phép xem dữ liệu bệnh nhân, hồ sơ điều trị của nhau)');