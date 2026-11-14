INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.EPAYMENT.MUST_PAY_ALL','0','Cấu hình bắt buộc thanh toán toàn bộ khi thực hiện thanh toán điện tử tại phòng khám'  || CHR(13) || CHR(10) ||
'- 1: Bắt buộc nếu tài khoản đủ số dư để thanh toán toàn bộ các dịch vụ thì mới thực hiện thanh toán'  || CHR(13) || CHR(10) ||
'- 0: Không bắt buộc. Cho phép thực hiện thanh toán 1 phần tương ứng với các y lệnh được chỉ định nhằm đảm bảo số tiền thanh toán nhỏ hơn hoặc bằng số dư hiện tại','HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_DEPARTMENT_TRAN.REQUIRED_BED_WHEN_RECEIVE_PATIENT_OPTION','0','Cấu hình bắt buộc chọn giường khi tiếp nhận chuyển khoa'  || CHR(13) || CHR(10) ||
'- 1: Bắt buộc chọn giường khi tiếp nhận chuyển khoa đối với bệnh nhân điều trị nội trú' || CHR(13) || CHR(10) ||
'- 0: Không bắt buộc.','HIS.Desktop.Plugins.BedRoomWithIn');

COMMIT;
