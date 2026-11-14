INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3','HIS.Desktop.Plugins.CallPatientNumOrder');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('6', 'HIS.Desktop.Plugins.TreatmentFundList');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.OLD_SYSTEM.INTEGRATION_TYPEE','0','Cấu hình hệ thống HIS cũ trong trường hợp có tích hợp. 0: Không tích hợp. 1: Phần mềm PMS (ĐK Trung Ương Cần Thơ)');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignPrescription.IsChooseDrugstore','0','Có mặc định chọn nhà thuốc ở form kê đơn hay không
1: Chọn.Khác 1: Không chọn');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ExpMestSaleCreate.IsCheckImpPrice','0','Xuất bán có tự động check nhập lại giá bán hay không. 1: Tự động check. Giá trị khác không tự động check');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.CALL_PATIENT_NUM_ORDER.DO_CAO.NUN_ORDER','','Chiều cao số thứ tự của màn hình chờ bệnh nhân tiếp đón (không có thì lấy mặc định của form)- giá trị px');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.CALL_PATIENT_NUM_ORDER.BACKGROUND_IMAGE','','đường dẫn ảnh background của màn hình chờ.');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.CALL_PATIENT_NUM_ORDER.DO_CAO.TITLE','','Chiều cao các dòng khác của màn hình chờ bệnh nhân tiếp đón (không có thì lấy mặc định của form - Giá trị px.');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.DESKTOP.CALL_PATIENT_CPA.OPTION','1','cấu hình lựa chọn cách gọi app CPA: 2 - Gọi hàm trả về stt cần đọc (không thực hiện đọc). còn lại - gọi hàm mặc định như hiện tại (có hiển thị và thực hiện đọc)');
update his_config set default_value ='300000' where key = 'HIS.EXECUTE_ROOM.MAX_TIME_AUTO_RELOAD';



