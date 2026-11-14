INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.EPAYMENT.EXECUTE_ROOM_PAYMENT_OPTION', '0', 
'Cấu hình tùy chọn nghiệp vụ thanh toán điện tử tại phòng khám' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Sử dụng nghiệp vụ tạm thu. Thực hiện giao dịch khi chỉ định dịch vụ kỹ thuật, khám thêm, kê đơn. Chỉ áp dụng đối với bệnh nhân không phải là BHYT, có sử dụng thẻ KCB thông minh. Quy trình xử lý tự động không yêu cầu bệnh nhân xác nhận bằng cách quẹt thẻ' || CHR(13) || CHR(10) ||
'- 2: Sử dụng nghiệp vụ thanh toán. Thực hiện giao dịch sau khi kết thúc điều trị. Cho phép áp dụng với cả bệnh nhân BHYT hoặc không phải BHYT, có sử dụng thẻ KCB thông minh. Quy trình xử lý có yêu cầu bệnh nhân xác nhận bằng cách quẹt thẻ'
, 'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Web.Plugins.AssignService,HIS.Web.Plugins.AssignPrescriptionPK');

UPDATE HIS_CONFIG SET VALUE = (SELECT VALUE FROM HIS_CONFIG WHERE KEY = 'MOS.EPAYMENT.IS_USING_EXECUTE_ROOM_PAYMENT') WHERE KEY = 'MOS.EPAYMENT.EXECUTE_ROOM_PAYMENT_OPTION';
COMMIT;