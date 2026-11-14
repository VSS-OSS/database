--chay tay script nay


--kiem tra xem co du lieu his_hein_approval nhung khong co du lieu doi ung trong his_hein_approval_bhyt --> xoa cac du lieu thua trong his_hein_approval
select count(1) from his_hein_approval a where not exists (select 1 from his_hein_approval_bhyt b where a.id = b.hein_approval_id); --neu perfect thi so lieu = 0
--neu so lieu tai cau select tren > 0 thi thuc hien cau lenh delete sau
delete from his_hein_approval a where not exists (select 1 from his_hein_approval_bhyt b where a.id = b.hein_approval_id); --so luong bi xoa = so luong cau select ben tren
--khi xoa bi loi HIS_RS.HIS_SERE_SERV_FK14 thi update sau do xoa lai
update his_sere_serv x set x.hein_approval_id = null where exists
(select 1 from his_hein_approval a where a.id = x.hein_approval_id and not exists (select 1 from his_hein_approval_bhyt b where a.id = b.hein_approval_id));
commit;


update his_hein_approval a set
LEVEL_CODE = (select LEVEL_CODE from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
RIGHT_ROUTE_CODE = (select RIGHT_ROUTE_CODE from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
RIGHT_ROUTE_TYPE_CODE = (select RIGHT_ROUTE_TYPE_CODE from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
LIVE_AREA_CODE = (select LIVE_AREA_CODE from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
HEIN_MEDI_ORG_CODE = (select HEIN_MEDI_ORG_CODE from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
HEIN_MEDI_ORG_NAME = (select HEIN_MEDI_ORG_NAME from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
HAS_BIRTH_CERTIFICATE = (select HAS_BIRTH_CERTIFICATE from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
HEIN_CARD_NUMBER = (select HEIN_CARD_NUMBER from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
HEIN_CARD_FROM_TIME = (select HEIN_CARD_FROM_TIME from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
HEIN_CARD_TO_TIME = (select HEIN_CARD_TO_TIME from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
NUM_ORDER = (select NUM_ORDER from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
ADDRESS = (select ADDRESS from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
CASHIER_ROOM_ID = (select CASHIER_ROOM_ID from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
JOIN_5_YEAR = (select JOIN_5_YEAR from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
PAID_6_MONTH = (select PAID_6_MONTH from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only),
FREE_CO_PAID_TIME = (select FREE_CO_PAID_TIME from his_hein_approval_bhyt b where a.id = b.hein_approval_id fetch first row only);

--kiem tra sau khi update
select count(1) from his_hein_approval where LEVEL_CODE IS NULL OR
RIGHT_ROUTE_CODE IS NULL OR
HEIN_MEDI_ORG_CODE IS NULL OR
HEIN_CARD_NUMBER IS NULL OR
HEIN_CARD_FROM_TIME IS NULL OR
HEIN_CARD_TO_TIME IS NULL OR
NUM_ORDER IS NULL OR
ADDRESS IS NULL OR
CASHIER_ROOM_ID IS NULL; --so luong phai = 0. Neu so luong > 0 thi lien he khoakn de duoc ho tro.
--neu so luong = 0 thi thuc hien tiep cac cau lenh sau

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (LEVEL_CODE NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (RIGHT_ROUTE_CODE NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (HEIN_MEDI_ORG_CODE NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (HEIN_CARD_NUMBER NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (HEIN_CARD_FROM_TIME NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (HEIN_CARD_TO_TIME NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (NUM_ORDER NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (ADDRESS NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL  
MODIFY (CASHIER_ROOM_ID NOT NULL);


--bo sung them constraint cho du lieu
ALTER TABLE "HIS_RS"."HIS_HEIN_APPROVAL" ADD CONSTRAINT "HIS_HEIN_APPROVAL_CHK2" CHECK (LENGTH(HEIN_CARD_NUMBER) = 15) ENABLE;
ALTER TABLE "HIS_RS"."HIS_HEIN_APPROVAL" ADD CONSTRAINT "HIS_HEIN_APPROVAL_CHK3" CHECK (LENGTH(HEIN_CARD_FROM_TIME) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_HEIN_APPROVAL" ADD CONSTRAINT "HIS_HEIN_APPROVAL_CHK4" CHECK (LENGTH(HEIN_CARD_TO_TIME) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_HEIN_APPROVAL" ADD CONSTRAINT "HIS_HEIN_APPROVAL_CHK5" CHECK (HEIN_CARD_FROM_TIME <= HEIN_CARD_TO_TIME) ENABLE;

--BACKUP
CREATE TABLE HIS_HEIN_APPROVAL_BHYT_BK AS SELECT * FROM HIS_HEIN_APPROVAL_BHYT;
CREATE SEQUENCE HIS_HEIN_APPROVAL_BHYT_BK_SEQ;

--DROP BANG HIS_HEIN_APPROVAL_BHYT
DROP TABLE HIS_HEIN_APPROVAL_BHYT;
DROP SEQUENCE HIS_HEIN_APPROVAL_BHYT_SEQ;

CREATE OR REPLACE VIEW V_HIS_HEIN_APPROVAL
AS SELECT HEAP.*,
TRTY.TREATMENT_TYPE_CODE,TRTY.TREATMENT_TYPE_NAME,TRTY.HEIN_TREATMENT_TYPE_CODE,
TREA.TREATMENT_CODE,TREA.PATIENT_ID,
PATY.PATIENT_TYPE_CODE,PATY.PATIENT_TYPE_NAME,PATY.IS_COPAYMENT,
PATI.PATIENT_CODE,PATI.FIRST_NAME,PATI.LAST_NAME,PATI.VIR_PATIENT_NAME,PATI.DOB,PATI.GENDER_ID,PATI.VIR_ADDRESS,PATI.HAS_NOT_DAY_DOB,
GEND.GENDER_CODE,GEND.GENDER_NAME,
CARO.CASHIER_ROOM_CODE,CARO.CASHIER_ROOM_NAME,CARO.ROOM_ID,
ROOM.DEPARTMENT_ID,
DEPA.DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME,DEPA.BRANCH_ID
FROM HIS_HEIN_APPROVAL HEAP
JOIN HIS_TREATMENT TREA ON HEAP.TREATMENT_ID = TREA.ID
JOIN HIS_TREATMENT_TYPE TRTY ON HEAP.TREATMENT_TYPE_ID = TRTY.ID
JOIN HIS_PATIENT_TYPE PATY ON HEAP.PATIENT_TYPE_ID = PATY.ID
JOIN HIS_PATIENT PATI ON TREA.PATIENT_ID = PATI.ID
JOIN HIS_GENDER GEND ON PATI.GENDER_ID = GEND.ID
JOIN HIS_CASHIER_ROOM CARO ON HEAP.CASHIER_ROOM_ID = CARO.ID
JOIN HIS_ROOM ROOM ON CARO.ROOM_ID = ROOM.ID
JOIN HIS_DEPARTMENT DEPA ON ROOM.DEPARTMENT_ID = DEPA.ID;

ALTER VIEW V_HIS_HEIN_APPROVAL
ADD CONSTRAINT V_HIS_HEIN_APPROVAL_ PRIMARY KEY 
(
  ID 
)
DISABLE;

