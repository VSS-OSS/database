--ninhdd
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00619','Chụp cát lớp','CT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00619' and category_code='CT');

--thaovtb
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Library.AlertHospitalFeeNotBHYT','0','Cấu hình cho phép thông báo đối với BN nếu thỏa mãn các điều kiện: + BN ko phải BHYT + Phòng làm việc là phòng cấp cứu. Nội dung thông báo "Bệnh nhân đã tạm ứng XXXX đồng" (nếu chưa tạm ứng thì hiển thị XXX = 0). Đặt 1: check, mặc định không check');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignPrescription.MedicineHasPaymentLimitBHYT','','Thuốc có giới hạn thanh toán BHYT, các mã loại thuốc (medicine_type_code) cách nhau bởi dấu ,');

