INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.HIS_SERVICE_REQ.SAMPLE_INFO_OPTION','',
'Cấu hình bắt buộc nhập thông tin người lấy mẫu/kỹ thuật viên khi xử lý dịch vụ' || CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập đối với dịch vụ có đối tượng thanh toán là BHYT'  || CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập đối với tất cả'  || CHR(13) || CHR(10) ||
'- Khác 1, 2: Không bắt buộc.');

UPDATE HIS_CONFIG SET DESCRIPTION ='Tùy chọn cấu hình thời gian để sinh mã lưu trữ' || CHR(13) || CHR(10) ||
'- 1: Theo thời gian lưu trữ.' || CHR(13) || CHR(10) ||
'- 2: Theo thời gian ra viện' || CHR(13) || CHR(10) ||
'- 3: Theo thời gian vào viện.'
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_SEED_TIME_OPTION';
