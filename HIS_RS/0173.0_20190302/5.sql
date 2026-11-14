INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.INTEGRATED_SYSTEM.DAY_NUMBER.SYNC','2','Số ngày lấy dữ liệu gửi sang hệ thống tích hợp (LIS, PACS,...) theo ngày y lệnh và thời điểm gửi dữ liệu. Chỉ lấy các dữ liệu có ngày chỉ định >= (ngày hiện tại - số ngày cấu hình)');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.IS_KEEPING_STORE_CODE','0','Cấu hình cho phép giữ "Mã lưu trữ" kể cả trong trường hợp hồ sơ bị loại ra khỏi tủ bệnh án hay không. 1: Có. 0: Không');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ServiceExecute.CĐHA.ValidNumberOfFilm','1','Màn hình xử lí CLS có bắt buộc nhập số film với loại dịch vụ là CĐHA hay không:
Giá trị 1: Bắt buộc
Giá trị khác hoặc không khai báo: Không bắt buộc');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ImpMestCreate.ValidBid','','Tại màn hình nhập thuốc vật tư để "BẮT BUỘC" phải nhập vào các trường nhập sau:
Số thầu, gói thầu, nhóm thầu, năm thầu');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.IS_USING_APPOINTMENT_SERVICE_IN_KIOSK_RECEPTION','0','Có sử dụng nghiệp vụ "Dịch vụ hẹn khám" khi đăng ký tại cây kiosk hay không?. 1: Có, 0: Không');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.ALLOWED_APPOINTMENT_DAY_BEFORE','0','Số ngày cho phép đi sớm so với ngày hẹn khám (khi đăng ký ở kiosk với trường hợp hẹn khám)');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.ALLOWED_APPOINTMENT_DAY_AFTER','0','Số ngày cho phép đi muộn so với ngày hẹn khám (khi đăng ký ở kiosk với trường hợp hẹn khám)');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ConnectionTest__ReturnResultWarningTime','0','Cảnh báo thời gian trả kết quả ở màn hình kết nối xét nghiệm hay không
1: Cảnh báo
0 hoặc không khai báo: không cảnh báo');