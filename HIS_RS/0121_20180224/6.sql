--update his_config (tiến)

DELETE HIS_CONFIG WHERE KEY = 'MOS.HIS_PRESCRIPTION.CHECK_MOBA_NOT_YET_IMPORTED.TIME';
INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.HIS_SERVICE.SERVICE_CODE.OVER_EXPEND', 'Mã của dịch vụ được cấu hình để lưu số tiền BN phải trả trong trường hợp số tiền dịch vụ hao phí vượt quá giới hạn so dich vu hao phi đính kèm dịch vụ (thường là trong trường hợp phẫu thuật) vượt quá giới hạn số tiền hao phí được cho phép (theo cấu hình)');
UPDATE HIS_CONFIG SET DESCRIPTION = 'Mã của gói chính sách giá "3 ngày 7 ngày" (Viện TIM)' WHERE KEY = 'MOS.HIS_PACKAGE.PACKAGE_CODE.3DAY7DAY';
INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.HIS_HEIN_APPROVAL.XML_FOLDER_PATH', 'Đường dẫn thư mục lưu file XML 917 BHYT trong trường hợp sử dụng tính năng tự động xuất XML917');
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.IS_GROUP', 1, 'Có gộp thông tin nội dung hóa đơn khi tạo hóa đơn đỏ hay không. 1: có gộp; Giá trị khác: không gộp');
INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.GOODS_GROUP_NAME', 'Tên mặt hàng trong trường hợp có gộp thông tin nội dung hóa đơn khi tạo hóa đơn đỏ');
INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.GOODS_GROUP_UNIT', 'Đơn vị tính trong trường hợp có gộp thông tin nội dung hóa đơn khi tạo hóa đơn đỏ');
INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.INVOICE_DETAIL.HEIN_DESCRIPTION', 'Mô tả của trong trường hợp dịch vụ BHYT khi tạo hóa đơn đỏ');
UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.HOSPITAL_FEE', DESCRIPTION = 'Mã của đối tượng bệnh nhân viện phí' WHERE KEY = 'MOS.HIS_PATIENT_TYPE.HOSPITAL_FEE';
UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.BHYT', DESCRIPTION = 'Mã của đối tượng bệnh nhân BHYT' WHERE KEY = 'DBCODE.HIS_RS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.BHYT';
INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.SERVICE', 'Mã của đối tượng bệnh nhân dịch vụ');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('MRS.HIS_SERVICE.SERVICE_CODE.KIDNEY_DIALYSISES', 'Các dịch vụ vật tư quả lọc thận');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Mã của dịch vụ được cấu hình để lưu số tiền BN phải trả trong trường hợp số tiền dịch vụ hao phí vượt quá giới hạn số tiền hao phí đính kèm dịch vụ (thường là trong trường hợp phẫu thuật) được cho phép (theo cấu hình)' WHERE KEY = 'MOS.HIS_SERVICE.SERVICE_CODE.OVER_EXPEND';

INSERT INTO HIS_CONFIG(KEY, DESCRIPTION) VALUES ('MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.OVER_EXPEND', 'Mã đối tượng thanh toán của dịch vụ lưu số tiền BN phải trả trong trường hợp số tiền dịch vụ hao phí vượt quá giới hạn số tiền hao phí đính kèm dịch vụ (thường là trong trường hợp phẫu thuật) được cho phép (theo cấu hình)');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tự động xuất XML sau khi giám định BHYT hay không. 1: Tự động; Giá trị khác: không tự động' WHERE KEY = 'MOS.HIS_HEIN_APPROVAL.IS_AUTO_EXPORT_XML';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình để không phép thu hồi các đơn xuất từ trủ trực. 1: Không; Giá trị khác: có', DEFAULT_VALUE = 1 WHERE KEY = 'MOS.HIS_MOBA_IMP_MEST.NOT_ALLOW_FOR_CABINET';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tỉ lệ tính tiền công khám thứ 2 đối với BN viện phí', DEFAULT_VALUE = 1 WHERE KEY = 'MOS.HIS_SERE_SERV.RATIO_FOR_2ND_EXAM_FOR_HOSPITAL_FEE';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Không chặn xử lý y lệnh đối với các hồ sơ BHYT đang thiếu viện phí. 1: không chặn; Giá trị khác: có chặn', DEFAULT_VALUE = 1 WHERE KEY = 'MOS.HIS_SERVICE_REQ.NOT_REQUIRE_FEE_FOR_BHYT';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Có cho phép sửa các y lệnh đã được bắt đầu hay không. 1: Cho phép; Giá trị khác: không cho phép', DEFAULT_VALUE = 0 WHERE KEY = 'MOS.HIS_SERVICE_REQ.ALLOW_MODIFYING_OF_STARTED';
UPDATE HIS_CONFIG SET KEY = 'MOS.TREATMENT.MANY_TREATMENT_PER_DAY_OPTION' WHERE KEY = 'MOS.MANY_TREATMENT_PER_DAY_OPTION';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Tự động khóa viện phí sau khi thực hiện giao dịch, BN không còn nợ tiền, không cần hoàn tiền và hồ sơ đã kết thúc điều trị', DEFAULT_VALUE = 1 WHERE KEY = 'MOS.HIS_TREATMENT.AUTO_LOCK_AFTER_BILL';
UPDATE HIS_CONFIG SET KEY = 'MOS.BHYT.LIMIT_HEIN_MEDICINE_PRICE.RIGHT_MEDI_ORG' WHERE KEY = 'MOS.LIMIT_HEIN_MEDICINE_PRICE.RIGHT_MEDI_ORG';
UPDATE HIS_CONFIG SET KEY = 'MOS.BHYT.LIMIT_HEIN_MEDICINE_PRICE.TRAN_PATI' WHERE KEY = 'MOS.LIMIT_HEIN_MEDICINE_PRICE.TRAN_PATI';

Insert into HIS_RS.HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (2,'HIS.Desktop.Plugins.BloodList');