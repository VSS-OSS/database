INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) select 'MOS.EPAYMENT.TERMINAL_SYTEM.ADDRESS', 'http://tos.onelink.vn/', 'Cấu hình địa chỉ backend quản lý thiết bị đầu cuối của hệ thống thẻ (TOS)', 'HIS.Desktop.Plugins.ExamServiceReqExecute' from dual where not exists (select 1 from his_config where key = 'MOS.EPAYMENT.TERMINAL_SYTEM.ADDRESS');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) select 'MOS.EPAYMENT.TERMINAL_SYTEM.SECURE_KEY', '', 
'Cấu hình mã bí mật phục vụ kết nối thiết bị do hệ thống thẻ cấp', 'HIS.Desktop.Plugins.ExamServiceReqExecute' from dual where not exists (select 1 from his_config where key = 'MOS.EPAYMENT.TERMINAL_SYTEM.SECURE_KEY');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) select 'HIS.Desktop.Plugins.RegisterExamKiosk.ThongBaoTrongTruongHopTraiTuyen', '', 'Cấu hình câu thông báo cho phép hiển thị khi đăng ký khám tại Ki-ốt với đối tượng là BHYT trái tuyến', 'HIS.Desktop.Plugins.RegisterExamKiosk' from dual where not exists (select 1 from his_config where key = 'HIS.Desktop.Plugins.RegisterExamKiosk.ThongBaoTrongTruongHopTraiTuyen');

UPDATE HIS_CONFIG SET KEY = 'HIS.Desktop.Plugins.ServiceExecute.PrintTimeOption',
DESCRIPTION = 'Tùy chọn hiển thị thông tin thời gian in (trường "In ngày") trên phiếu trả kết quả X-quang, Siêu âm, Nội soi, Thăm dò chức năng' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 0: Ẩn thông tin thời gian in' || CHR(13) || CHR(10) || 
'- 1: Hiển thị thời gian in theo thời gian của máy trạm' || CHR(13) || CHR(10) || 
'- 2: Hiển thị thời gian in theo thời gian của máy chủ',
default_value = TO_CLOB('1')
WHERE KEY = 'HIS.Desktop.Plugins.ServiceExecute.HideTimePrint';

UPDATE HIS_CONFIG SET VALUE = '0' WHERE (CAST(VALUE AS VARCHAR2(1)) = '1' OR (VALUE IS NULL AND CAST(DEFAULT_VALUE AS VARCHAR2(1)) = '1')) AND KEY = 'HIS.Desktop.Plugins.ServiceExecute.PrintTimeOption';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) select 'HIS.Desktop.Plugins.DepositService.ShowInPatientPrescriptionOption', '0', 
'Cấu hình cho phép hiển thị thuốc/vật tư của đơn điều trị nội trú tại màn hình tạm (ứng) thu dịch vụ', 'HIS.Desktop.Plugins.DepositService' from dual where not exists (select 1 from his_config where key = 'HIS.Desktop.Plugins.DepositService.ShowInPatientPrescriptionOption');


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình tính giá dịch vụ phẫu thuật thủ thuật phát sinh' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 0: Chỉ tính 1 phần giá (80% hoặc 50% tùy trường hợp) với dịch vụ PTTT phát sinh và phần chi phí còn lại bệnh nhân KHÔNG PHẢI thanh toán' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||  
'- 1: Trong trường hợp dịch vụ không có giá chênh lệch thì chỉ tính 1 phần giá (80% hoặc 50% tùy trường hợp) với dịch vụ PTTT phát sinh và phần chi phí còn lại bệnh nhân PHẢI thanh toán. Với trường hợp dịch vụ có giá chênh lệch sẽ tính tương tự cấu hình giá trị 0' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||  
'- 2: Chỉ tính 1 phần giá (80% hoặc 50% tùy trường hợp) với dịch vụ PTTT phát sinh và phần chi phí còn lại bệnh nhân PHẢI thanh toán cho cả trường hợp dịch vụ có giá chênh lệch và không có giá chênh lệch'
WHERE KEY = 'MOS.BHYT.CALC_ARISING_SURG_PRICE_OPTION';


UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_TRANSACTION.ALLOW_TO_DEPOSIT_INPATIENT_PRESCRIPTION' WHERE KEY = 'HIS.Desktop.Plugins.DepositService.ShowInPatientPrescriptionOption';

COMMIT;