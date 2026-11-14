INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.ICD_SERVICE.CONTRAINDICATED.WARNING_OPTION','0','Tùy chọn Cảnh báo dịch vụ/thuốc/hoạt chất chống chỉ dịnh với ICD:'|| CHR(13) || CHR(10) ||
'0 - Không chặn/cảnh báo.' || CHR(13) || CHR(10) ||
'1 - Chặn.' || CHR(13) || CHR(10) ||
'2 - Cảnh báo.',
'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.DESKTOP.ASSIGN_SERVICE.WARNING_MAX_PATIENT_BY_DAY.OPTION','0','Tùy chọn cảnh báo quá số lượng bệnh nhân xử lý trên ngày của phòng xử lý CLS:'|| CHR(13) || CHR(10) ||
'0 - Không cảnh báo.' || CHR(13) || CHR(10) ||
'1 - Cảnh báo nếu có chọn phòng xử lý ở màn hình chỉ định.',
'HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_HOUR_XB','0','Cấu hình thời gian tính theo giờ.Thực hiện cập nhật trạng thái đơn thành "bệnh nhân ko lấy" và trả lại khả dụng cho kho của các đơn xuất bán và (thời gian hiện tại - thời gian tạo đơn) > thời gian cấu hình.');

commit;


UPDATE HIS_ICD_SERVICE
SET IS_INDICATION = 1 WHERE (IS_INDICATION IS NULL OR IS_INDICATION <> 1) AND (IS_CONTRAINDICATION IS NULL OR IS_CONTRAINDICATION <> 1);

commit;