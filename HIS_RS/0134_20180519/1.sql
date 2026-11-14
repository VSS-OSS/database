REM INSERTING into HIS_IMP_MEST_TYPE
SET DEFINE OFF;
Insert into HIS_IMP_MEST_TYPE (ID,CREATE_TIME,MODIFY_TIME,CREATOR,MODIFIER,APP_CREATOR,APP_MODIFIER,IS_ACTIVE,IS_DELETE,GROUP_CODE,IMP_MEST_TYPE_CODE,IMP_MEST_TYPE_NAME) values (15,20180516104740,20180516104740,null,null,null,null,1,0,null,'15','Bán trả lại');

update his_exp_mest_type set exp_mest_type_name = 'Bán' where id = 8;

--ninhdd bổ sung
insert into his_config (key,DEFAULT_VALUE, value,description) values ('MRS.HIS_RS.HIS_ROOM.ROOM_CODE.YHCT','','','Mã phòng khám YHCT');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('MRS.HIS_RS.HIS_DEPARTMENT.HIS_DEPARTMENT_CODE__YHCT','','','Mã khoa đông y');

--ngocnt bổ sung
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY','','0','Cấu hình khoảng thời gian (tính theo ngày). Cho phép cấu hình 1 phiếu xuất có loại là đơn phòng khám, nếu sau khoảng thời gian này, tính từ lúc tạo, nếu không được thực xuất thì sẽ bị đánh dấu là "không lấy". Khả dụng thuốc trong phiếu xuất sẽ được trả lại kho');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.QN','','04','Đối tượng bệnh nhân là QN');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.UC.UCHein.IsTempQN','','04','Cấu hình đối tượng bệnh nhân để hiển thị check Thẻ tạm');
