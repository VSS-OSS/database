ALTER TABLE HIS_PATIENT 
ADD (OWN_BRANCH_ID NUMBER(19) );

ALTER TABLE HIS_PATIENT 
ADD (IS_OWN_BRANCH_WAIT NUMBER(2) );

CREATE INDEX HIS_PATIENT_INDEX3 ON HIS_PATIENT (OWN_BRANCH_ID);

ALTER TABLE HIS_PATIENT
ADD CONSTRAINT HIS_PATIENT_FK6 FOREIGN KEY
(
  OWN_BRANCH_ID 
)
REFERENCES HIS_BRANCH
(
  ID 
)
ENABLE;

COMMENT ON COLUMN HIS_PATIENT.OWN_BRANCH_ID IS 'Co so quan ly (y te du phong)';

alter table HIS_PATIENT modify (RECENT_SERVICE_ID invisible);
alter table HIS_PATIENT modify (RECENT_ROOM_ID invisible);
alter table HIS_PATIENT modify (IS_CHRONIC invisible);
alter table HIS_PATIENT modify (BHYT_URL invisible);
alter table HIS_PATIENT modify (AVATAR_URL invisible);
alter table HIS_PATIENT modify (TDL_HEIN_CARD_NUMBER invisible);
alter table HIS_PATIENT modify (PATIENT_STORE_CODE invisible);
alter table HIS_PATIENT modify (HRM_EMPLOYEE_CODE invisible);
alter table HIS_PATIENT modify (BORN_PROVINCE_CODE invisible);
alter table HIS_PATIENT modify (BORN_PROVINCE_NAME invisible);
alter table HIS_PATIENT modify (BLOOD_ABO_CODE invisible);
alter table HIS_PATIENT modify (BLOOD_RH_CODE invisible);
alter table HIS_PATIENT modify (CMND_NUMBER invisible);
alter table HIS_PATIENT modify (CMND_DATE invisible);
alter table HIS_PATIENT modify (CMND_PLACE invisible);
alter table HIS_PATIENT modify (CCCD_NUMBER invisible);
alter table HIS_PATIENT modify (CCCD_DATE invisible);
alter table HIS_PATIENT modify (CCCD_PLACE invisible);
alter table HIS_PATIENT modify (MOTHER_NAME invisible);
alter table HIS_PATIENT modify (FATHER_NAME invisible);
alter table HIS_PATIENT modify (HOUSEHOLD_CODE invisible);
alter table HIS_PATIENT modify (HOUSEHOLD_RELATION_NAME invisible);
alter table HIS_PATIENT modify (PT_PATHOLOGICAL_HISTORY invisible);
alter table HIS_PATIENT modify (PT_PATHOLOGICAL_HISTORY_FAMILY invisible);
alter table HIS_PATIENT modify (RECENT_SERVICE_ID visible);
alter table HIS_PATIENT modify (RECENT_ROOM_ID visible);
alter table HIS_PATIENT modify (IS_CHRONIC visible);
alter table HIS_PATIENT modify (BHYT_URL visible);
alter table HIS_PATIENT modify (AVATAR_URL visible);
alter table HIS_PATIENT modify (TDL_HEIN_CARD_NUMBER visible);
alter table HIS_PATIENT modify (PATIENT_STORE_CODE visible);
alter table HIS_PATIENT modify (HRM_EMPLOYEE_CODE visible);
alter table HIS_PATIENT modify (BORN_PROVINCE_CODE visible);
alter table HIS_PATIENT modify (BORN_PROVINCE_NAME visible);
alter table HIS_PATIENT modify (BLOOD_ABO_CODE visible);
alter table HIS_PATIENT modify (BLOOD_RH_CODE visible);
alter table HIS_PATIENT modify (CMND_NUMBER visible);
alter table HIS_PATIENT modify (CMND_DATE visible);
alter table HIS_PATIENT modify (CMND_PLACE visible);
alter table HIS_PATIENT modify (CCCD_NUMBER visible);
alter table HIS_PATIENT modify (CCCD_DATE visible);
alter table HIS_PATIENT modify (CCCD_PLACE visible);
alter table HIS_PATIENT modify (MOTHER_NAME visible);
alter table HIS_PATIENT modify (FATHER_NAME visible);
alter table HIS_PATIENT modify (HOUSEHOLD_CODE visible);
alter table HIS_PATIENT modify (HOUSEHOLD_RELATION_NAME visible);
alter table HIS_PATIENT modify (PT_PATHOLOGICAL_HISTORY visible);
alter table HIS_PATIENT modify (PT_PATHOLOGICAL_HISTORY_FAMILY visible);

COMMENT ON COLUMN HIS_PATIENT.IS_OWN_BRANCH_WAIT IS '1-Doi chuyen co so quan ly';

CREATE OR REPLACE VIEW V_HIS_PATIENT
AS SELECT PATI.*,
GEND.GENDER_CODE,GEND.GENDER_NAME,
MIRA.MILITARY_RANK_CODE,MIRA.MILITARY_RANK_NAME,MIRA.NUM_ORDER,
WOPL.WORK_PLACE_CODE,WOPL.WORK_PLACE_NAME,WOPL.ADDRESS AS WORK_PLACE_ADDRESS
FROM HIS_PATIENT PATI
JOIN HIS_GENDER GEND ON PATI.GENDER_ID = GEND.ID
LEFT JOIN HIS_MILITARY_RANK MIRA ON PATI.MILITARY_RANK_ID = MIRA.ID
LEFT JOIN HIS_WORK_PLACE WOPL ON PATI.WORK_PLACE_ID = WOPL.ID;

ALTER VIEW V_HIS_PATIENT
ADD CONSTRAINT V_HIS_PATIENT_ PRIMARY KEY 
(
  ID 
)
DISABLE;

ALTER TABLE HIS_BRANCH 
ADD (PROVINCE_CODE VARCHAR2(3 BYTE) );

ALTER TABLE HIS_BRANCH 
ADD (PROVINCE_NAME VARCHAR2(100 BYTE) );

ALTER TABLE HIS_BRANCH 
ADD (DISTRICT_CODE VARCHAR2(4 BYTE) );

ALTER TABLE HIS_BRANCH 
ADD (DISTRICT_NAME VARCHAR2(100 BYTE) );

ALTER TABLE HIS_BRANCH 
ADD (COMMUNE_CODE VARCHAR2(6 BYTE) );

ALTER TABLE HIS_BRANCH 
ADD (COMMUNE_NAME VARCHAR2(100 BYTE) );

