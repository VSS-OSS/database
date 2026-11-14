--ninhdd
Insert into HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) values ('MRS.HIS_DEATH_WITHIN.DEATH_WITHIN_CODE_TBM',null,'05','Mã tử vong trên bàn mổ');
Insert into HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) values ('MRS.HIS_PTTT_CATASTROPHE.PTTT_CATASTROPHE_CODE_NK',null,'02','Mã tai biến nhiễm khuẩn');
Insert into HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) values ('MRS.HIS_PTTT_CATASTROPHE.PTTT_CATASTROPHE_CODE_GMHS',null,'01','Mã tai biến gây mê hồi sức');

--ngocnt
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_SERVICE_REQ.JUST_ALLOW_DOCTOR_ASSIGN_SERVICE','','0',' Chỉ cho phép bác sỹ được phép chỉ định DVKT, giá trị = 1 thì check, khác thì không check');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_SERVICE_REQ.JUST_ALLOW_DOCTOR_PRESCRIPTION','','0','Chỉ cho phép bác sỹ được phép kê đơn nếu trong đơn có thuốc,, giá trị = 1 thì check, khác thì không check ');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('CONFIG_KEY__IS_USE_HID_SYNC','','0','Cấu hình đồng bộ dữ liệu lên hệ thống Hồ sơ sức khỏe cá nhân. Giá trị 1: đồng bộ. Giá trị khác 1 hoặc rỗng: không đồng bộ ');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_TREATMENT.STORE_CODE_SEED_TIME_OPTION','','1','Tùy chọn cấu hình thời gian để sinh mã lưu trữ: 1: Theo thời gian lưu trữ. 2: Theo thời gian ra viện');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.AssignPrescription.MedicineLimitAssign','','','Thuốc thuộc giới hạn chỉ định
Giá trị truyền vào là mã thuốc và cách nhau ","');
update his_config set description = 'Cấu hình định dạng sinh mã lưu trữ.
1: Mã lưu trữ có dạng: XXXXXX/YY. Trong đó: X: số tự tăng; Y: 2 chữ số cuối của năm.
2: Mã lưu trữ có dạng PYYXXXXXX. Trong đó: P: mã đối tượng bệnh nhân; Y: 2 chữ số cuối của năm; X: số tự tăng.
3: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó:
KKKKK: Mã khoa kết thúc điều trị ( Tối đa 5 kí tự).
TTTTT: Thứ tự lưu trữ của hồ sơ đó của khoa(Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).
YY: Năm lưu trữ.
4: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó:
KKKKK: Mã kho lưu trữ ( Tối đa 5 kí tự).
TTTTT: Thứ tự lưu trữ của hồ sơ đó của kho (Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ).
YY: Năm lưu trữ.''' where key = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION';