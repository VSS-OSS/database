update acs_module set icon_link = 'lich-su.png' where module_link = 'HIS.Desktop.Plugins.TreatmentHistory';
update acs_module set icon_link = 'tu-benh-an.png' where module_link = 'HIS.Desktop.Plugins.MedicalStore';
update acs_module set icon_link = 'tu-benh-an.png' where module_link = 'HIS.Desktop.Plugins.HisDataStore';
update acs_module set icon_link = 'canh-bao.png' where module_link = 'HIS.Desktop.Plugins.FeeHospitalWarning';
update acs_module set icon_link = 'muon.png' where module_link = 'HIS.Desktop.Plugins.TreatmentBorrowList';

update acs_module set module_name = 'Ki-ốt' where module_link = 'HIS.Desktop.Plugins.RegisterExamKiosk';
update acs_module set module_name = 'Xử lý khám/cls' where module_link = 'HIS.Desktop.Plugins.ExecuteRoom';
update acs_module set module_name = 'Lấy mẫu bệnh phẩm' where module_link = 'HIS.Desktop.Plugins.SampleCollectionRoom';


--Nếu db release thì chỉnh lại id cho đẹp
INSERT INTO "ACS_RS"."ACS_ROLE" (ROLE_CODE, ROLE_NAME) VALUES ('NHAAN', 'Nhà ăn');
INSERT INTO "ACS_RS"."ACS_ROLE" (ROLE_CODE, ROLE_NAME) VALUES ('DUYETMO', 'Duyệt mổ');

--Nếu db release thì chỉnh lại id cho đẹp
INSERT INTO ACS_CONTROL(CONTROL_CODE,CONTROL_NAME) VALUES ('HIS000011','Duyệt lịch');
INSERT INTO ACS_CONTROL(CONTROL_CODE,CONTROL_NAME) VALUES ('HIS000012','Hủy duyệt lịch');
INSERT INTO ACS_CONTROL(CONTROL_CODE,CONTROL_NAME) VALUES ('HIS000013','Duyệt kế hoạch');
INSERT INTO ACS_CONTROL(CONTROL_CODE,CONTROL_NAME) VALUES ('HIS000014','Từ chối duyệt kế hoạch');
INSERT INTO ACS_CONTROL(CONTROL_CODE,CONTROL_NAME) VALUES ('HIS000015','Hủy duyệt kế hoạch');


INSERT INTO ACS_CONTROL_ROLE (CONTROL_ID,ROLE_ID) VALUES ((SELECT A.ID FROM ACS_CONTROL A WHERE A.CONTROL_CODE = 'HIS000011' FETCH FIRST ROWS ONLY),(SELECT A.ID FROM ACS_ROLE A WHERE A.ROLE_CODE = 'DUYETMO'));
INSERT INTO ACS_CONTROL_ROLE (CONTROL_ID,ROLE_ID) VALUES ((SELECT A.ID FROM ACS_CONTROL A WHERE A.CONTROL_CODE = 'HIS000012' FETCH FIRST ROWS ONLY),(SELECT A.ID FROM ACS_ROLE A WHERE A.ROLE_CODE = 'DUYETMO'));
INSERT INTO ACS_CONTROL_ROLE (CONTROL_ID,ROLE_ID) VALUES ((SELECT A.ID FROM ACS_CONTROL A WHERE A.CONTROL_CODE = 'HIS000013' FETCH FIRST ROWS ONLY),(SELECT A.ID FROM ACS_ROLE A WHERE A.ROLE_CODE = 'DUYETMO'));
INSERT INTO ACS_CONTROL_ROLE (CONTROL_ID,ROLE_ID) VALUES ((SELECT A.ID FROM ACS_CONTROL A WHERE A.CONTROL_CODE = 'HIS000014' FETCH FIRST ROWS ONLY),(SELECT A.ID FROM ACS_ROLE A WHERE A.ROLE_CODE = 'DUYETMO'));
INSERT INTO ACS_CONTROL_ROLE (CONTROL_ID,ROLE_ID) VALUES ((SELECT A.ID FROM ACS_CONTROL A WHERE A.CONTROL_CODE = 'HIS000015' FETCH FIRST ROWS ONLY),(SELECT A.ID FROM ACS_ROLE A WHERE A.ROLE_CODE = 'DUYETMO'));
