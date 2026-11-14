--NgocNT

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_TREATMENT.IS_USING_LASTEST_ICD','0','1: Khi chỉ định dịch vụ, tự động lấy thông tin ICD của lần điều trị gần nhất trong trường hợp hồ sơ chưa có thông tin ICD và không tiếp đón bằng mã hẹn khám.
Khác 1: Không tự động'); --db release bi loi uk
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.IsAllowPrintTransferHospitalAfterLockFee', '0', '1: Chỉ cho phép in giấy chuyển viện khi đã khóa viện phí. Khác 1: không check');
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.IsAllowPrintOutHospitalAfterLockFee', '0', '1: Chỉ cho phép in giấy ra viện khi đã khóa viện phí. Khác 1: không check');
UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'HIS.Desktop.IsAllowPrintTransferHospitalAfterLockFee' AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE VALUE = '1' AND KEY = 'HIS.Desktop.AllowPrint.Finish');
UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'HIS.Desktop.IsAllowPrintOutHospitalAfterLockFee' AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE VALUE = '1' AND KEY = 'HIS.Desktop.AllowPrint.Finish');

DELETE FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.AllowPrint.Finish';