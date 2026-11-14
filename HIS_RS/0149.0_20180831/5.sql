--QUAN TRỌNG: CHẠY TAY
--KHOAKN sửa lại nghiệp vụ cho đơn giản, fix mã đối tượng khám sức khỏe là KSK

--Nếu người chạy script tại bệnh viện thấy không tạo được patient_type có mã KSK thì kiểm tra lại xem đối tượng này có phải thực là khám sức khỏe không
--Nếu không thì đổi mã của bản ghi hiện có sang mã khác và chạy lại insert
--Nếu thực là khám sức khỏe thì chỉ cần cập nhật trường IS_COPAYMENT = 1

INSERT INTO "HIS_RS"."HIS_PATIENT_TYPE" (PATIENT_TYPE_CODE, PATIENT_TYPE_NAME, IS_COPAYMENT) VALUES ('KSK', 'Khám sức khỏe', '1');
--đối với db release thì chạy script sau, mục đích lấy được id đẹp cho đối tượng mặc định này
--INSERT INTO "HIS_RS"."HIS_PATIENT_TYPE" (ID,PATIENT_TYPE_CODE, PATIENT_TYPE_NAME, IS_COPAYMENT) VALUES (2, 'KSK', 'Khám sức khỏe', '1');

INSERT INTO HIS_CONFIG (KEY, VALUE, DESCRIPTION) VALUES ('MOS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.KSK', 'KSK', 'Mã đối tượng khám sức khỏe');

delete from HIS_CONFIG where key='HIS.DESKTOP.TREATMENT_FINISH.CHECK_FINISH_TIME';
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('6', 'HIS.Desktop.Plugins.KskContract');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3', 'HIS.Desktop.Plugins.KskContract');
