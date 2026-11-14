insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00615','Điện tim','DT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00615' and category_code='DT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00615','Siêu âm','SA' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00615' and category_code='SA');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.SurgServiceReqExecute.TakeIntrucionTimeByServiceReq','0','Có mặc định lấy thời gian y lệnh làm thời gian bắt đầu xử lý PTTT với y lệnh là thủ thuật hay không?
0- không lấy
1- Có lấy');
update his_config set description = 'Có cho phép nhập barcode tại màn hình kết nối XN
nếu = 1 không cho phép  (sinh mã barcode tự động)
Nếu = 0 cho phép',DEFAULT_VALUE ='1' where key = 'LIS.LIS_SAMPLE.IS_AUTO_CREATE_BARCODE';

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3','HIS.Desktop.Plugins.RegisterV3');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1','HIS.Desktop.Plugins.VitaminA');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1','HIS.Desktop.Plugins.VitaminAList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3','HIS.Desktop.Plugins.VitaminAList');