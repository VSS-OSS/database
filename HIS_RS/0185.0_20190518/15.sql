WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TRANSACTION.SET_TREATMENT_FEE_INFO', '0', '1: Lưu lại chi tiết thông tin viện phí của hồ sơ khi tạo giao dịch. Khác 1: Không lưu');