INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.MedicalStore.BLUE_WARNING_STORE_TIME','','Cấu hình số giờ  hiển thị cảnh báo màu xanh với hồ sơ chưa được  lưu trữ bệnh án.Nếu hồ sơ chưa được lưu trữ và có thời gian hiện tại - thời gian khóa viện phí  > thời gian cấu hình  => Hồ sơ bệnh án hiển thị màu xanh');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.MedicalStore.ORANGE_WARNING_STORE_TIME','','Cấu hình số giờ  hiển thị cảnh báo màu cam với hồ sơ chưa được  lưu trữ bệnh án.Nếu hồ sơ chưa được lưu trữ và có thời gian hiện tại - thời gian khóa viện phí  > thời gian cấu hình  => Hồ sơ bệnh án hiển thị màu cam');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.SMS_MARCHENT.MARCHENT_CODE','','mã bệnh viện do hệ thống SMS cung cấp');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.SMS_MARCHENT.SERCURITY_CODE','','mã an toàn do hệ thống SMS cung cấp');
Insert into HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) values ('HIS.Desktop.Plugins.Library.EmrGenerate.SignType','1','Cấu hình loại ký sử dụng USB token hay sử dụng server HSM. Đặt 1 là sử dụng USB token ký, 2 là sử dụng HSM server để ký, mặc định là sử dụng USB token');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HAS_CONNECTION_EMR','0','Cấu hình xác định hệ thống có chạy EMR hay không
1: có
khác 1: không');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MUST_BE_APPROVED_BEFORE_PROCESS_SURGERY','0','Có bắt buộc duyệt phẫu thuật hay không
giá trị 1: phải duyệt phẫu thuật mới hiển thị ở phòng xử lý PT.
giá trị 0: tự động hiển thị ở phòng xử lý, không cần phải lên lịch và duyệt');

-- da chay  ban 163.1 - vien nao da len ban nay thi da có key nay (co the bi loi da ton tai)
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignPrescription.IsBlockWhileAcinByMedicineType','1','Key cấu hình hệ thống có chặn hay không khi kê đơn thuốc tương tác với nhau:
giá trị 1: chặn không cho bổ sung
giá trị #1: chỉ hiển thị cảnh báo');


INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.ApprovalSurgery');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'EMR.Desktop.Plugins.EmrTreatmentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'EMR.Desktop.Plugins.EmrSignDocumentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'EMR.Desktop.Plugins.EmrDocumentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.CallPatientV6');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('9', 'HIS.Desktop.Plugins.HisRationSum');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('6', 'EMR.Desktop.Plugins.EmrSignDocumentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('6', 'EMR.Desktop.Plugins.EmrDocumentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'EMR.Desktop.Plugins.EmrTreatmentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'EMR.Desktop.Plugins.EmrSignDocumentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'EMR.Desktop.Plugins.EmrDocumentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('5', 'EMR.Desktop.Plugins.EmrTreatmentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('5', 'EMR.Desktop.Plugins.EmrSignDocumentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('5', 'EMR.Desktop.Plugins.EmrDocumentList');