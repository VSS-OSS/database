INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TRANSACTION.DO_NOT_ALLOW_CANCEL_BILL_IF_SERVICE_REQ_IS_PROCESSED', '0', ('1: Không cho phép hủy giao dịch thanh toán dối với hồ sơ khám, không phải BHYT và chi tiết giao dịch đã được thực hiện'), 'HIS.Desktop.Plugins.TransactionCancel');

COMMIT;