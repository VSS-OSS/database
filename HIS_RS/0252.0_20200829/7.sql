WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Có chặn không cho thanh toán các dịch vụ khi chưa khóa điều trị:' || CHR(13) || CHR(10) || 
'Giá trị 1: chỉ bắt bn BHYT.' || CHR(13) || CHR(10) || 
'Giá trị 2: bắt buộc với tất cả các đối tượng bệnh nhân.' || CHR(13) || CHR(10) || 
'Giá trị 3: Chỉ khóa nút "Thanh toán" ở chức năng "Viện phí".' || CHR(13) || CHR(10) || 
'Mặc định null không bắt buộc.'
WHERE KEY = 'MOS.HIS_BILL.BHYT.MUST_FINISH_TREATMENT_BEFORE_BILLING';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Care.IsPrintMerge', '0', 'Cấu hình có in gộp phiếu chăm sóc hay không. Đăt 1: có. Khác: không');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Tracking.IsPrintMerge', '0', 'Cấu hình có in gộp tờ điều trị hay không. Đăt 1: có. Khác: không');


COMMIT;