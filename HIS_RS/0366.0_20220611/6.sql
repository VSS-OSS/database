INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ServiceExecute.AllowToEditFinishTimeGreaterThanCurrentTime','1',
'Cho phép sửa thời gian kết thúc lớn hơn thời gian hiện tại hay không' || CHR(13) || CHR(10) ||
'1 - Cho phép sửa' || CHR(13) || CHR(10) ||
'Khác 1 - Không cho phép sửa');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.AUTO_CREATE_RATION.TIME_OPTION','12:05',
'Cấu hình thiết lập thời gian trong ngày tự động chỉ định suất ăn' || CHR(13) || CHR(10) ||
'Thời gian có dạng HH:mm. Trong đó HH có giá trị từ 0 đến 23 và mm có giá trị từ 0 đến 59.' || CHR(13) || CHR(10) ||
'Ví dụ cấu hình lúc 1 giờ 15 phút chiều sẽ điền giá trị là: 13:15');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TreatmentFinish.CheckingRationOption',null,
'Cấu hình kiểm tra số lượng suất ăn của hồ sơ so với số ngày điều trị.' || CHR(13) || CHR(10) ||
'- 1: Cảnh báo vẫn cho kết thúc nếu số lượng suất ăn lớn hơn số ngày điều trị.' || CHR(13) || CHR(10) ||
'- 2: Chặn không cho kết thúc nếu số lượng suất ăn lớn hơn số ngày điều trị.' || CHR(13) || CHR(10) ||
'Khác 1,2; Không kiểm tra.', 'HIS.Desktop.Plugins.TreatmentFinish');

COMMIT;