INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.ICD_CODE_TO_APPLY_RESTRICT_PATIENT_TYPE_BY_OTHER_SOURCE_PAID', NULL, 
'Khai báo các mã ICD (ngăn cách bởi dấu ";") mà trong trường hợp chẩn đoán chính nằm trong các mã này và không có chẩn đoán phụ thì các thuốc/vật tư sẽ không cho phép kê đối tượng thanh toán là BHYT nếu không có thông tin "Nguồn khác chi trả"'
, 'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.AssignPrescriptionCLS');

INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Transaction.BillOther.AutoCancel',
'Cấu hình tự động hủy tất cả các giao dịch thanh toán khác khi hủy giao dịch thanh toán dịch vụ.' || CHR(13) || CHR(10) ||
'- 1: Áp dụng.'  || CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng.',
'HIS.Desktop.Plugins.TransactionCancel');

COMMIT;