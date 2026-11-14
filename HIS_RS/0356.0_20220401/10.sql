INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.HisAssignBlood.AllowToAssignDifferenceBloodOption', '0', 
'Tùy chọn cho phép kê máu với thông tin nhóm máu/RH khác với thông tin nhóm máu/RH của bệnh nhân hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Chặn không cho phép kê' || CHR(13) || CHR(10) ||
'- Khác 1: Cảnh báo nhưng vẫn cho phép kê'
, 'HIS.Desktop.Plugins.HisAssignBlood');
COMMIT;

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.IS_SPLIT_BLOOD_PRESCRIPTION_BY_TYPE', '0', 
'Tùy chọn cho phép tách phiếu trong trường hợp kê máu có nhiều hơn một loại máu/chế phẩm máu khác nhau' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Tự động tách thành các phiếu khác nhau tương ứng với loại máu/chế phẩm máu khác nhau' || CHR(13) || CHR(10) ||
'- Khác 1: Không tách'
, 'HIS.Desktop.Plugins.HisAssignBlood');
COMMIT;


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignPrescription.MestRoomOption', '0', 
'Tùy chọn để cho phép lấy thiết lập "kho xuất - phòng" khi kê đơn' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Cho phép lấy thiết lập "kho xuất - phòng" theo phòng khám chính thay vì phòng người dùng đang làm việc trong trường hợp kê đơn tại phòng khám' || CHR(13) || CHR(10) ||
'- 0: Lấy thiết lập "kho xuất - phòng" theo phòng người dùng đang làm việc'
, 'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionYHCT');
COMMIT;

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn chặn xử trí hẹn khám với bệnh nhân BHYT' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Chặn với bệnh nhân BHYT trái tuyến hoặc thời gian hẹn khám lớn hơn hạn thẻ đến.'|| CHR(13) || CHR(10) ||
'- 2: Chặn với bệnh nhân BHYT trái tuyến và được tiếp đón với loại là hẹn khám'|| CHR(13) || CHR(10) ||
'- Giá trị khác: Không chặn.'
WHERE KEY = 'MOS.HIS_TREATMENT.FINISH.BLOCK_APPOINTMENT';