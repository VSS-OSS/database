--quan trọng: chạy tay từng khối và cẩn thận

INSERT INTO "HIS_RS"."HIS_VACC_HEALTH_STT" (ID, VACC_HEALTH_STT_CODE, VACC_HEALTH_STT_NAME) VALUES ('1', '01', 'Khỏi');
INSERT INTO "HIS_RS"."HIS_VACC_HEALTH_STT" (ID, VACC_HEALTH_STT_CODE, VACC_HEALTH_STT_NAME) VALUES ('2', '02', 'Di chứng');
INSERT INTO "HIS_RS"."HIS_VACC_HEALTH_STT" (ID, VACC_HEALTH_STT_CODE, VACC_HEALTH_STT_NAME) VALUES ('3', '03', 'Tử vong');
INSERT INTO "HIS_RS"."HIS_VACC_HEALTH_STT" (ID, VACC_HEALTH_STT_CODE, VACC_HEALTH_STT_NAME) VALUES ('4', '04', 'Khác');

INSERT INTO "HIS_RS"."HIS_VACC_REACT_PLACE" (ID, VACC_REACT_PLACE_CODE, VACC_REACT_PLACE_NAME) VALUES ('1', '01', 'Nhà');
INSERT INTO "HIS_RS"."HIS_VACC_REACT_PLACE" (ID, VACC_REACT_PLACE_CODE, VACC_REACT_PLACE_NAME) VALUES ('2', '02', 'Trạm y tế');
INSERT INTO "HIS_RS"."HIS_VACC_REACT_PLACE" (ID, VACC_REACT_PLACE_CODE, VACC_REACT_PLACE_NAME) VALUES ('3', '03', 'Bệnh viện tuyến huyện');
INSERT INTO "HIS_RS"."HIS_VACC_REACT_PLACE" (ID, VACC_REACT_PLACE_CODE, VACC_REACT_PLACE_NAME) VALUES ('4', '04', 'Bệnh viện tuyến tỉnh, trung ương');
INSERT INTO "HIS_RS"."HIS_VACC_REACT_PLACE" (ID, VACC_REACT_PLACE_CODE, VACC_REACT_PLACE_NAME) VALUES ('5', '05', 'Y tế tư nhân');
INSERT INTO "HIS_RS"."HIS_VACC_REACT_PLACE" (ID, VACC_REACT_PLACE_CODE, VACC_REACT_PLACE_NAME) VALUES ('6', '06', 'Khác');

--xử lý dữ liệu loại dịch vụ để load động module xử lý yêu cầu dịch vụ (#13219)
/*
Xử lý khám : HIS.Desktop.Plugins.ExamServiceReqExecute
Xét nghiệm : HIS.Desktop.Plugins.TestServiceReqExcute
Chẩn đoán hình ảnh, thăm dò chức năng, nội soi, siêu âm, giải phẫu bệnh lý : HIS.Desktop.Plugins.ServiceExecute
Phẫu thuật, thủ thuật : HIS.Desktop.Plugins.SurgServiceReqExecute
Phục hồi chức năng : HIS.Desktop.Plugins.RehaServiceReqExecute
*/
INSERT INTO "HIS_RS"."HIS_EXE_SERVICE_MODULE" (ID, EXE_SERVICE_MODULE_NAME, MODULE_LINK) VALUES ('1', 'Khám', 'HIS.Desktop.Plugins.ExamServiceReqExecute');
INSERT INTO "HIS_RS"."HIS_EXE_SERVICE_MODULE" (ID, EXE_SERVICE_MODULE_NAME, MODULE_LINK) VALUES ('2', 'Phẫu thuật thủ thuật', 'HIS.Desktop.Plugins.SurgServiceReqExecute');
INSERT INTO "HIS_RS"."HIS_EXE_SERVICE_MODULE" (ID, EXE_SERVICE_MODULE_NAME, MODULE_LINK) VALUES ('3', 'Phục hồi chức năng', 'HIS.Desktop.Plugins.RehaServiceReqExecute');
INSERT INTO "HIS_RS"."HIS_EXE_SERVICE_MODULE" (ID, EXE_SERVICE_MODULE_NAME, MODULE_LINK) VALUES ('4', 'Xét nghiệm', 'HIS.Desktop.Plugins.TestServiceReqExcute');
INSERT INTO "HIS_RS"."HIS_EXE_SERVICE_MODULE" (ID, EXE_SERVICE_MODULE_NAME, MODULE_LINK) VALUES ('5', 'CĐHA, TDCN, Nội soi, Siêu âm, GPBL', 'HIS.Desktop.Plugins.ServiceExecute');



--update dữ liệu cho loại dịch vụ
--đầu tiên kiểm tra bảng HIS_SERVICE_TYPE xem ID có tương ứng với các loại giống như các câu update sau comment hay không. Nếu lệch thì báo khoakn xử lý trước.
UPDATE HIS_SERVICE_TYPE SET EXE_SERVICE_MODULE_ID = 1 WHERE ID IN (1); --kham
UPDATE HIS_SERVICE_TYPE SET EXE_SERVICE_MODULE_ID = 2 WHERE ID IN (4,11); --phau thuat thu thuat
UPDATE HIS_SERVICE_TYPE SET EXE_SERVICE_MODULE_ID = 3 WHERE ID IN (13); --phcn
UPDATE HIS_SERVICE_TYPE SET EXE_SERVICE_MODULE_ID = 4 WHERE ID IN (2); --xet nghiem
UPDATE HIS_SERVICE_TYPE SET EXE_SERVICE_MODULE_ID = 5 WHERE ID IN (3,5,9,10,15); --CĐHA, TDCN, Nội soi, Siêu âm, GPBL




--update dữ liệu cho các service_req cũ
--đầu tiên kiểm tra bảng HIS_SERVICE_REQ_TYPE xem ID có tương ứng với các loại giống như các câu update sau comment hay không. Nếu lệch thì báo khoakn xử lý trước.
--lưu ý: cần chạy lại đoạn script này 1 lần nữa tại file 98.sql để đảm bảo không bị sót dữ liệu
UPDATE HIS_SERVICE_REQ SET EXE_SERVICE_MODULE_ID = 1 WHERE EXE_SERVICE_MODULE_ID IS NULL AND SERVICE_REQ_TYPE_ID IN (1) ; --kham
UPDATE HIS_SERVICE_REQ SET EXE_SERVICE_MODULE_ID = 2 WHERE EXE_SERVICE_MODULE_ID IS NULL AND SERVICE_REQ_TYPE_ID IN (4,10); --phau thuat thu thuat
UPDATE HIS_SERVICE_REQ SET EXE_SERVICE_MODULE_ID = 3 WHERE EXE_SERVICE_MODULE_ID IS NULL AND SERVICE_REQ_TYPE_ID IN (12); --phcn
UPDATE HIS_SERVICE_REQ SET EXE_SERVICE_MODULE_ID = 4 WHERE EXE_SERVICE_MODULE_ID IS NULL AND SERVICE_REQ_TYPE_ID IN (2); --xet nghiem
UPDATE HIS_SERVICE_REQ SET EXE_SERVICE_MODULE_ID = 5 WHERE EXE_SERVICE_MODULE_ID IS NULL AND SERVICE_REQ_TYPE_ID IN (3,5,8,9,13); --CĐHA, TDCN, Nội soi, Siêu âm, GPBL


--không viết tiếp vào script này