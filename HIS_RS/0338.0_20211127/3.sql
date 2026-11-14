INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.IS_USING_SUB_PRESCRIPTION_MECHANISM', '0', 
'Có áp dụng cơ chế đơn phòng khám phụ hay không.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 0: Không áp dụng' || CHR(13) || CHR(10) ||
'- 1: Có áp dụng. Lúc này các phòng khám thêm lúc kê đơn trong kho thì sẽ tạo ra "đơn phụ" không chiếm khả dụng. Khi phòng khám chính kê đơn, phần mềm sẽ tự động chọn thuốc/vật tư theo các thuốc/vật tư đã được kê trong các "đơn phụ" cho phép người dùng chỉnh sửa, bổ sung.'
, 'HIS.Desktop.Plugins.AssignPrescriptionPK');

COMMIT;