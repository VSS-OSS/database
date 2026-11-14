update his_config set description = 'Có bắt buộc nhập mạch và huyết áp ở màn hình xử lý khám 1 : Bắt buộc với tất cả bệnh nhân
2 : Chỉ bắt buộc với bệnh nhân >16 tuổi
0: Không bắt buộc'  where key = 'HIS.UC.DHST__REQUIRED_PULSE_BLOOD_PRESSURE';
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.ExamServiceReqExecute.HospitalizationReasonRequired','0','Xử lý khám có bắt buộc nhập lý do khám mới cho  kê đơn phòng khám:
1: bắt buộc nhập
0: không bắt buộc)');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.AssignPrescription.TutorialFormat','1','Cách hiển thị hướng dẫn sử dụng ở form kê đơn
1. như hiện tại. Ngày <đường dùng> <số lượng tổng số 1 ngày> <đơn vị> / số lần : thời điểm trong ngày : số lượng <Dạng dùng>
ví dụ: ngày uống 4 viên/ 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn
2. theo yêu cầu CVC. Ngày <đường dùng> số lần : thời điểm trong ngày : số lượng <Dạng dùng>
ví dụ ngày uống 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn
ko nhập sáng trưa chiều tối sẽ không ra hướng dẫn sử dụng)');

--lệnh này bị lỗi UK1 trên db release (đã tồn tại key) --> ko sao
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_TREATMENT.IS_CHECK_TODAY_FINISH_TREATMENT','0','Cấu hình có cảnh báo hồ sơ kết thúc trong ngày hay không. 1: có, 0: không');