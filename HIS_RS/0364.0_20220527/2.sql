INSERT INTO HIS_CONFIG(KEY,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.ASSIGN_ROOM_BY_EXECUTED',
'Cấu hình tự động chọn phòng xử lý theo phòng trước đó bệnh nhân đã xử lý khi bác sĩ không chọn phòng' || CHR(13) || CHR(10) ||
'- 1: Ưu tiên chọn phòng xử lý theo phòng trước đó bệnh nhân đã làm.' || CHR(13) || CHR(10) ||
'- Khác 1: không ưu tiên',
'HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG(KEY,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.GENERATE_BARCODE.OPTION',
'Cấu hinh khai báo kiểu sinh barcode tự động' || CHR(13) || CHR(10) ||
'- 1: Sinh theo định dạng DXXXX: trong đó D là ngày trong tuần (2,3,4,5,6,7,8). XXXX là stt tăng từ 1 - n trong ngày, độ dài của XXXX sẽ = giá trị của key cấu hình MOS.HIS_SERVICE_REQ.LIS_SID_LENGTH trừ cho 1.' || CHR(13) || CHR(10) ||
'- Khác 1: Sinh theo số tăng dần độ dài theo giá trị của key cấu hình MOS.HIS_SERVICE_REQ.LIS_SID_LENGTH',
'HIS.Desktop.Plugins.AssignService');

COMMIT;