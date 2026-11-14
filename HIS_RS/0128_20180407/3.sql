--ngocnt
update his_config set description = 'Có hiển thị vật tư trong vùng thông tin gán y lệnh tờ điều trị hay không?: Giá trị 1: có hiển thị  - Giá trị #1 hoặc không khai báo: Không hiển thị''' where key = 'HIS.Desktop.Plugins.Tracking.IsMaterial';
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.DESKTOP.TREATMENT_FINISH.CHECK_ASSIGN_SERVICE_BED','1','0','1 - Kiểm tra đã chỉ định dịch vụ giường với bn nội trú chưa.
0 - Không kiểm tra');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.ServiceExecute.ConnectPacsByFss','0','0','1: kết nối PACS bằng fss
khác 1: kết nối bằng LAN');
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.PACS_IP','[{"Ip":"Ip","User":"User","Password":"Password"}]','[{"Ip":"Ip","User":"User","Password":"Password"}]','Key cấu hình địa chỉ máy chủ pacs share folder chứa ảnh:
Nếu có nhiều máy chủ pacs khác nhau có thể cấu hình bộ địa chỉ riêng cho từng máy và phân cách bằng dấu ","
1 máy sẽ có 1 bộ cấu hình trong ngoặc "{}":
Ip: Địa chỉ LAN của máy chủ PACS(nên để IP tĩnh)
User: tên đăng nhập máy chủ (không có để trống)
Password: mật khẩu máy chủ ( không có để trống)
Giá trị mặc định là mẫu để khai báo cho đúng chuẩn.');
delete from HIS_CONFIG where key='DBCODE.HIS_RS.HIS_PATIENT_TYPE.PATIENT_TYPE_CODE.VP';

--ninhdd
insert into HIS_CONFIG (key,value,default_value,description) values ('MRS.HIS_ICD.ICD_CODE.FETUS','','','Mã bệnh khám thai');

insert into HIS_CONFIG (key,value,default_value,description) values ('MRS.HIS_SERVICE.SERVICE_CODE.HIV','','','Mã dịch vụ xét nghiệm HIV');

insert into HIS_CONFIG (key,value,default_value,description) values ('MRS.HIS_SERVICE.SERVICE_CODE.HBSAG','','','Mã dịch vụ xét nghiệm HbsAg');
insert into HIS_CONFIG (key,value,default_value,description) values ('MRS.HIS_RS.HIS_REPAY_REASON.REPAY_REASON_CODE__01','','','Mã lí do hoàn ứng 01');

insert into HIS_CONFIG (key,value,default_value,description) values ('MRS.HIS_RS.HIS_REPAY_REASON.REPAY_REASON_CODE__02','','','Mã lí do hoàn ứng 02');

insert into HIS_CONFIG (key,value,default_value,description) values ('MRS.HIS_RS.HIS_REPAY_REASON.REPAY_REASON_CODE__03','','','Mã lí do hoàn ứng 03');

insert into HIS_CONFIG (key,value,default_value,description) values ('MRS.HIS_RS.HIS_REPAY_REASON.REPAY_REASON_CODE__04','','','Mã lí do hoàn ứng 04');

--tiencb
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_SERVICE_REQ.CHECK_EXAM_ROOM_LIMIT', '0', '1: Không cho phòng khám xử lý vượt quá số lượng BN quy định (không tính BN nội trú chuyển khám chuyên khoa).
0: Không kiểm tra');

ALTER TABLE HIS_SERVICE_REQ 
ADD (TREATMENT_TYPE_ID NUMBER(19) );

ALTER TABLE HIS_SERVICE_REQ
ADD CONSTRAINT HIS_SERVICE_REQ_FK21 FOREIGN KEY
(
 TREATMENT_TYPE_ID 
)
REFERENCES HIS_TREATMENT_TYPE
(
 ID 
)
ENABLE;

UPDATE HIS_EXP_MEST_MATERIAL EMM 
SET EMM.TDL_SERVICE_REQ_ID = (SELECT EXP.SERVICE_REQ_ID FROM HIS_EXP_MEST EXP WHERE EXP.ID = EMM.EXP_MEST_ID)
WHERE EXISTS (SELECT 1 FROM HIS_EXP_MEST EXP WHERE EXP.ID = EMM.EXP_MEST_ID AND EXP.SERVICE_REQ_ID IS NOT NULL)
AND EMM.TDL_SERVICE_REQ_ID IS NULL;

UPDATE HIS_EXP_MEST_MEDICINE EMM 
SET EMM.TDL_SERVICE_REQ_ID = (SELECT EXP.SERVICE_REQ_ID FROM HIS_EXP_MEST EXP WHERE EXP.ID = EMM.EXP_MEST_ID)
WHERE EXISTS (SELECT 1 FROM HIS_EXP_MEST EXP WHERE EXP.ID = EMM.EXP_MEST_ID AND EXP.SERVICE_REQ_ID IS NOT NULL)
AND EMM.TDL_SERVICE_REQ_ID IS NULL;

UPDATE HIS_EXP_MEST_BLOOD EMM 
SET EMM.TDL_SERVICE_REQ_ID = (SELECT EXP.SERVICE_REQ_ID FROM HIS_EXP_MEST EXP WHERE EXP.ID = EMM.EXP_MEST_ID)
WHERE EXISTS (SELECT 1 FROM HIS_EXP_MEST EXP WHERE EXP.ID = EMM.EXP_MEST_ID AND EXP.SERVICE_REQ_ID IS NOT NULL)
AND EMM.TDL_SERVICE_REQ_ID IS NULL;