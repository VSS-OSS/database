ALTER TABLE YDT_TREATMENT 
DROP CONSTRAINT YDT_TREATMENT_UK1;

ALTER TABLE YDT_TREATMENT  
MODIFY (TREATMENT_CODE NULL);

ALTER TABLE YDT_TREATMENT  
MODIFY (CARD_CODE NULL);

ALTER TABLE YDT_TREATMENT  
MODIFY (SERVICE_CODE NULL);

ALTER TABLE YDT_TREATMENT 
ADD (PERSON_CODE VARCHAR2(10) );

COMMENT ON COLUMN YDT_TREATMENT.TREATMENT_CODE IS 'Khong bat buoc, ko set UK, de tang su long leo';

alter table YDT_TREATMENT modify (TREATMENT_CODE invisible);
alter table YDT_TREATMENT modify (CARD_CODE invisible);
alter table YDT_TREATMENT modify (SERVICE_CODE invisible);
alter table YDT_TREATMENT modify (TREATMENT_RESULT_NAME invisible);
alter table YDT_TREATMENT modify (TREATMENT_END_TYPE_NAME invisible);
alter table YDT_TREATMENT modify (ICD_CODE invisible);
alter table YDT_TREATMENT modify (ICD_NAME invisible);
alter table YDT_TREATMENT modify (ICD_SUB_CODE invisible);
alter table YDT_TREATMENT modify (ICD_TEXT invisible);
alter table YDT_TREATMENT modify (END_LOGINNAME invisible);
alter table YDT_TREATMENT modify (END_USERNAME invisible);
alter table YDT_TREATMENT modify (END_ROOM_NAME invisible);
alter table YDT_TREATMENT modify (END_DEPARTMENT_NAME invisible);
alter table YDT_TREATMENT modify (DOCTOR_LOGINNAME invisible);
alter table YDT_TREATMENT modify (DOCTOR_USERNAME invisible);
alter table YDT_TREATMENT modify (CLINICAL_NOTE invisible);
alter table YDT_TREATMENT modify (SUBCLINICAL_RESULT invisible);
alter table YDT_TREATMENT modify (TREATMENT_DIRECTION invisible);
alter table YDT_TREATMENT modify (TREATMENT_METHOD invisible);
alter table YDT_TREATMENT modify (PATIENT_CONDITION invisible);
alter table YDT_TREATMENT modify (CLINICAL_IN_TIME invisible);
alter table YDT_TREATMENT modify (OUT_TIME invisible);
alter table YDT_TREATMENT modify (IN_TIME invisible);
alter table YDT_TREATMENT modify (IN_USERNAME invisible);
alter table YDT_TREATMENT modify (IN_ROOM_NAME invisible);
alter table YDT_TREATMENT modify (IN_DEPARTMENT_NAME invisible);
alter table YDT_TREATMENT modify (IN_ICD_CODE invisible);
alter table YDT_TREATMENT modify (IN_ICD_NAME invisible);
alter table YDT_TREATMENT modify (IN_ICD_SUB_CODE invisible);
alter table YDT_TREATMENT modify (IN_ICD_TEXT invisible);
alter table YDT_TREATMENT modify (IS_REMOTE invisible);
alter table YDT_TREATMENT modify (IS_EMERGENCY invisible);
alter table YDT_TREATMENT modify (TREATMENT_CODE visible);
alter table YDT_TREATMENT modify (CARD_CODE visible);
alter table YDT_TREATMENT modify (SERVICE_CODE visible);
alter table YDT_TREATMENT modify (TREATMENT_RESULT_NAME visible);
alter table YDT_TREATMENT modify (TREATMENT_END_TYPE_NAME visible);
alter table YDT_TREATMENT modify (ICD_CODE visible);
alter table YDT_TREATMENT modify (ICD_NAME visible);
alter table YDT_TREATMENT modify (ICD_SUB_CODE visible);
alter table YDT_TREATMENT modify (ICD_TEXT visible);
alter table YDT_TREATMENT modify (END_LOGINNAME visible);
alter table YDT_TREATMENT modify (END_USERNAME visible);
alter table YDT_TREATMENT modify (END_ROOM_NAME visible);
alter table YDT_TREATMENT modify (END_DEPARTMENT_NAME visible);
alter table YDT_TREATMENT modify (DOCTOR_LOGINNAME visible);
alter table YDT_TREATMENT modify (DOCTOR_USERNAME visible);
alter table YDT_TREATMENT modify (CLINICAL_NOTE visible);
alter table YDT_TREATMENT modify (SUBCLINICAL_RESULT visible);
alter table YDT_TREATMENT modify (TREATMENT_DIRECTION visible);
alter table YDT_TREATMENT modify (TREATMENT_METHOD visible);
alter table YDT_TREATMENT modify (PATIENT_CONDITION visible);
alter table YDT_TREATMENT modify (CLINICAL_IN_TIME visible);
alter table YDT_TREATMENT modify (OUT_TIME visible);
alter table YDT_TREATMENT modify (IN_TIME visible);
alter table YDT_TREATMENT modify (IN_USERNAME visible);
alter table YDT_TREATMENT modify (IN_ROOM_NAME visible);
alter table YDT_TREATMENT modify (IN_DEPARTMENT_NAME visible);
alter table YDT_TREATMENT modify (IN_ICD_CODE visible);
alter table YDT_TREATMENT modify (IN_ICD_NAME visible);
alter table YDT_TREATMENT modify (IN_ICD_SUB_CODE visible);
alter table YDT_TREATMENT modify (IN_ICD_TEXT visible);
alter table YDT_TREATMENT modify (IS_REMOTE visible);
alter table YDT_TREATMENT modify (IS_EMERGENCY visible);

COMMENT ON COLUMN YDT_TREATMENT.PERSON_CODE IS 'Khong bat buoc, chap nhan se lam sach du lieu sau';

ALTER TABLE YDT_HOSPITAL 
ADD (HEIN_MEDI_ORG_CODE VARCHAR2(6) );

COMMENT ON COLUMN YDT_HOSPITAL.HEIN_MEDI_ORG_CODE IS 'Ma BHYT cap cho don vi';

ALTER TABLE YDT_TREATMENT  
MODIFY (PERSON_CODE NOT NULL);

COMMENT ON COLUMN YDT_TREATMENT.PERSON_CODE IS '';

ALTER TABLE YDT_TREATMENT  
MODIFY (PERSON_CODE VARCHAR2(12 BYTE) );

ALTER TABLE YDT_SERVICE 
ADD (INTRUCTION_DATE NUMBER(14) );

CREATE INDEX YDT_SERVICE_INDEX3 ON YDT_SERVICE (INTRUCTION_DATE ASC);

CREATE OR REPLACE VIEW V_YDT_SERVICE
AS SELECT SERV.*,
SETY.SERVICE_TYPE_CODE,SETY.SERVICE_TYPE_NAME
FROM YDT_SERVICE SERV
JOIN YDT_SERVICE_TYPE SETY ON SERV.SERVICE_TYPE_ID = SETY.ID;

ALTER VIEW V_YDT_SERVICE
ADD CONSTRAINT V_YDT_SERVICE_ PRIMARY KEY 
(
 ID 
)
DISABLE;

alter table YDT_SERVICE modify (HEIN_PRICE invisible);
alter table YDT_SERVICE modify (PATIENT_PRICE invisible);
alter table YDT_SERVICE modify (REQUEST_LOGINNAME invisible);
alter table YDT_SERVICE modify (REQUEST_USERNAME invisible);
alter table YDT_SERVICE modify (REQUEST_ROOM_NAME invisible);
alter table YDT_SERVICE modify (REQUEST_DEPARTMENT_NAME invisible);
alter table YDT_SERVICE modify (EXECUTE_LOGINNAME invisible);
alter table YDT_SERVICE modify (EXECUTE_USERNAME invisible);
alter table YDT_SERVICE modify (EXECUTE_ROOM_NAME invisible);
alter table YDT_SERVICE modify (EXECUTE_DEPARTMENT_NAME invisible);
alter table YDT_SERVICE modify (HEIN_SERVICE_BHYT_CODE invisible);
alter table YDT_SERVICE modify (HEIN_SERVICE_BHYT_NAME invisible);
alter table YDT_SERVICE modify (HOSPITALIZATION_REASON invisible);
alter table YDT_SERVICE modify (PATHOLOGICAL_PROCESS invisible);
alter table YDT_SERVICE modify (PATHOLOGICAL_HISTORY invisible);
alter table YDT_SERVICE modify (PATHOLOGICAL_HISTORY_FAMILY invisible);
alter table YDT_SERVICE modify (FULL_EXAM invisible);
alter table YDT_SERVICE modify (PART_EXAM invisible);
alter table YDT_SERVICE modify (PART_EXAM_CIRCULATION invisible);
alter table YDT_SERVICE modify (PART_EXAM_RESPIRATORY invisible);
alter table YDT_SERVICE modify (PART_EXAM_DIGESTION invisible);
alter table YDT_SERVICE modify (PART_EXAM_KIDNEY_UROLOGY invisible);
alter table YDT_SERVICE modify (PART_EXAM_NEUROLOGICAL invisible);
alter table YDT_SERVICE modify (PART_EXAM_MUSCLE_BONE invisible);
alter table YDT_SERVICE modify (PART_EXAM_ENT invisible);
alter table YDT_SERVICE modify (PART_EXAM_STOMATOLOGY invisible);
alter table YDT_SERVICE modify (PART_EXAM_EYE invisible);
alter table YDT_SERVICE modify (PART_EXAM_OEND invisible);
alter table YDT_SERVICE modify (PART_EXAM_MENTAL invisible);
alter table YDT_SERVICE modify (PART_EXAM_OBSTETRIC invisible);
alter table YDT_SERVICE modify (PART_EXAM_NUTRITION invisible);
alter table YDT_SERVICE modify (PART_EXAM_MOTION invisible);
alter table YDT_SERVICE modify (NEXT_TREATMENT_INSTRUCTION invisible);
alter table YDT_SERVICE modify (SUBCLINICAL invisible);
alter table YDT_SERVICE modify (TREATMENT_INSTRUCTION invisible);
alter table YDT_SERVICE modify (NOTE invisible);
alter table YDT_SERVICE modify (SICK_DAY invisible);

alter table YDT_SERVICE modify (HEIN_PRICE visible);
alter table YDT_SERVICE modify (PATIENT_PRICE visible);
alter table YDT_SERVICE modify (REQUEST_LOGINNAME visible);
alter table YDT_SERVICE modify (REQUEST_USERNAME visible);
alter table YDT_SERVICE modify (REQUEST_ROOM_NAME visible);
alter table YDT_SERVICE modify (REQUEST_DEPARTMENT_NAME visible);
alter table YDT_SERVICE modify (EXECUTE_LOGINNAME visible);
alter table YDT_SERVICE modify (EXECUTE_USERNAME visible);
alter table YDT_SERVICE modify (EXECUTE_ROOM_NAME visible);
alter table YDT_SERVICE modify (EXECUTE_DEPARTMENT_NAME visible);
alter table YDT_SERVICE modify (HEIN_SERVICE_BHYT_CODE visible);
alter table YDT_SERVICE modify (HEIN_SERVICE_BHYT_NAME visible);
alter table YDT_SERVICE modify (HOSPITALIZATION_REASON visible);
alter table YDT_SERVICE modify (PATHOLOGICAL_PROCESS visible);
alter table YDT_SERVICE modify (PATHOLOGICAL_HISTORY visible);
alter table YDT_SERVICE modify (PATHOLOGICAL_HISTORY_FAMILY visible);
alter table YDT_SERVICE modify (FULL_EXAM visible);
alter table YDT_SERVICE modify (PART_EXAM visible);
alter table YDT_SERVICE modify (PART_EXAM_CIRCULATION visible);
alter table YDT_SERVICE modify (PART_EXAM_RESPIRATORY visible);
alter table YDT_SERVICE modify (PART_EXAM_DIGESTION visible);
alter table YDT_SERVICE modify (PART_EXAM_KIDNEY_UROLOGY visible);
alter table YDT_SERVICE modify (PART_EXAM_NEUROLOGICAL visible);
alter table YDT_SERVICE modify (PART_EXAM_MUSCLE_BONE visible);
alter table YDT_SERVICE modify (PART_EXAM_ENT visible);
alter table YDT_SERVICE modify (PART_EXAM_STOMATOLOGY visible);
alter table YDT_SERVICE modify (PART_EXAM_EYE visible);
alter table YDT_SERVICE modify (PART_EXAM_OEND visible);
alter table YDT_SERVICE modify (PART_EXAM_MENTAL visible);
alter table YDT_SERVICE modify (PART_EXAM_OBSTETRIC visible);
alter table YDT_SERVICE modify (PART_EXAM_NUTRITION visible);
alter table YDT_SERVICE modify (PART_EXAM_MOTION visible);
alter table YDT_SERVICE modify (NEXT_TREATMENT_INSTRUCTION visible);
alter table YDT_SERVICE modify (SUBCLINICAL visible);
alter table YDT_SERVICE modify (TREATMENT_INSTRUCTION visible);
alter table YDT_SERVICE modify (NOTE visible);
alter table YDT_SERVICE modify (SICK_DAY visible);

UPDATE YDT_SERVICE SET INTRUCTION_DATE = (INTRUCTION_TIME - MOD(INTRUCTION_TIME, 1000000));

ALTER TABLE YDT_TREATMENT 
ADD (MEDI_ORG_CODE VARCHAR2(6) );

ALTER TABLE YDT_TREATMENT 
ADD (MEDI_ORG_NAME VARCHAR2(500) );

COMMENT ON COLUMN YDT_TREATMENT.MEDI_ORG_CODE IS 'Ma co so dieu tri (theo ma bhyt)';

alter table YDT_TREATMENT modify (TREATMENT_CODE invisible);
alter table YDT_TREATMENT modify (CARD_CODE invisible);
alter table YDT_TREATMENT modify (SERVICE_CODE invisible);
alter table YDT_TREATMENT modify (TREATMENT_RESULT_NAME invisible);
alter table YDT_TREATMENT modify (TREATMENT_END_TYPE_NAME invisible);
alter table YDT_TREATMENT modify (ICD_CODE invisible);
alter table YDT_TREATMENT modify (ICD_NAME invisible);
alter table YDT_TREATMENT modify (ICD_SUB_CODE invisible);
alter table YDT_TREATMENT modify (ICD_TEXT invisible);
alter table YDT_TREATMENT modify (END_LOGINNAME invisible);
alter table YDT_TREATMENT modify (END_USERNAME invisible);
alter table YDT_TREATMENT modify (END_ROOM_NAME invisible);
alter table YDT_TREATMENT modify (END_DEPARTMENT_NAME invisible);
alter table YDT_TREATMENT modify (DOCTOR_LOGINNAME invisible);
alter table YDT_TREATMENT modify (DOCTOR_USERNAME invisible);
alter table YDT_TREATMENT modify (CLINICAL_NOTE invisible);
alter table YDT_TREATMENT modify (SUBCLINICAL_RESULT invisible);
alter table YDT_TREATMENT modify (TREATMENT_DIRECTION invisible);
alter table YDT_TREATMENT modify (TREATMENT_METHOD invisible);
alter table YDT_TREATMENT modify (PATIENT_CONDITION invisible);
alter table YDT_TREATMENT modify (CLINICAL_IN_TIME invisible);
alter table YDT_TREATMENT modify (OUT_TIME invisible);
alter table YDT_TREATMENT modify (IN_TIME invisible);
alter table YDT_TREATMENT modify (IN_USERNAME invisible);
alter table YDT_TREATMENT modify (IN_ROOM_NAME invisible);
alter table YDT_TREATMENT modify (IN_DEPARTMENT_NAME invisible);
alter table YDT_TREATMENT modify (IN_ICD_CODE invisible);
alter table YDT_TREATMENT modify (IN_ICD_NAME invisible);
alter table YDT_TREATMENT modify (IN_ICD_SUB_CODE invisible);
alter table YDT_TREATMENT modify (IN_ICD_TEXT invisible);
alter table YDT_TREATMENT modify (IS_REMOTE invisible);
alter table YDT_TREATMENT modify (IS_EMERGENCY invisible);
alter table YDT_TREATMENT modify (TREATMENT_CODE visible);
alter table YDT_TREATMENT modify (CARD_CODE visible);
alter table YDT_TREATMENT modify (SERVICE_CODE visible);
alter table YDT_TREATMENT modify (TREATMENT_RESULT_NAME visible);
alter table YDT_TREATMENT modify (TREATMENT_END_TYPE_NAME visible);
alter table YDT_TREATMENT modify (ICD_CODE visible);
alter table YDT_TREATMENT modify (ICD_NAME visible);
alter table YDT_TREATMENT modify (ICD_SUB_CODE visible);
alter table YDT_TREATMENT modify (ICD_TEXT visible);
alter table YDT_TREATMENT modify (END_LOGINNAME visible);
alter table YDT_TREATMENT modify (END_USERNAME visible);
alter table YDT_TREATMENT modify (END_ROOM_NAME visible);
alter table YDT_TREATMENT modify (END_DEPARTMENT_NAME visible);
alter table YDT_TREATMENT modify (DOCTOR_LOGINNAME visible);
alter table YDT_TREATMENT modify (DOCTOR_USERNAME visible);
alter table YDT_TREATMENT modify (CLINICAL_NOTE visible);
alter table YDT_TREATMENT modify (SUBCLINICAL_RESULT visible);
alter table YDT_TREATMENT modify (TREATMENT_DIRECTION visible);
alter table YDT_TREATMENT modify (TREATMENT_METHOD visible);
alter table YDT_TREATMENT modify (PATIENT_CONDITION visible);
alter table YDT_TREATMENT modify (CLINICAL_IN_TIME visible);
alter table YDT_TREATMENT modify (OUT_TIME visible);
alter table YDT_TREATMENT modify (IN_TIME visible);
alter table YDT_TREATMENT modify (IN_USERNAME visible);
alter table YDT_TREATMENT modify (IN_ROOM_NAME visible);
alter table YDT_TREATMENT modify (IN_DEPARTMENT_NAME visible);
alter table YDT_TREATMENT modify (IN_ICD_CODE visible);
alter table YDT_TREATMENT modify (IN_ICD_NAME visible);
alter table YDT_TREATMENT modify (IN_ICD_SUB_CODE visible);
alter table YDT_TREATMENT modify (IN_ICD_TEXT visible);
alter table YDT_TREATMENT modify (IS_REMOTE visible);
alter table YDT_TREATMENT modify (IS_EMERGENCY visible);

ALTER TABLE YDT_TREATMENT RENAME COLUMN MEDI_ORG_CODE TO BRANCH_CODE;

ALTER TABLE YDT_TREATMENT RENAME COLUMN MEDI_ORG_NAME TO BRANCH_NAME;

ALTER TABLE YDT_SERVICE_TYPE 
ADD (NUM_ORDER NUMBER(19) );

CREATE OR REPLACE VIEW V_YDT_SERVICE
AS SELECT SERV.*,
SETY.SERVICE_TYPE_CODE,SETY.SERVICE_TYPE_NAME,SETY.NUM_ORDER
FROM YDT_SERVICE SERV
JOIN YDT_SERVICE_TYPE SETY ON SERV.SERVICE_TYPE_ID = SETY.ID;

ALTER VIEW V_YDT_SERVICE
ADD CONSTRAINT V_YDT_SERVICE_ PRIMARY KEY 
(
  ID 
)
DISABLE;

update Ydt_Service_Type set num_order = 1 where id = 1;
update Ydt_Service_Type set num_order = 5 where id = 2;
update Ydt_Service_Type set num_order = 6 where id = 3;
update Ydt_Service_Type set num_order = 10 where id = 4;
update Ydt_Service_Type set num_order = 12 where id = 5;
update Ydt_Service_Type set num_order = 2 where id = 6;
update Ydt_Service_Type set num_order = 3 where id = 7;
update Ydt_Service_Type set num_order = 14 where id = 8;
update Ydt_Service_Type set num_order = 7 where id = 9;
update Ydt_Service_Type set num_order = 8 where id = 10;
update Ydt_Service_Type set num_order = 9 where id = 11;
update Ydt_Service_Type set num_order = 15 where id = 12;
update Ydt_Service_Type set num_order = 13 where id = 13;
update Ydt_Service_Type set num_order = 4 where id = 14;
update Ydt_Service_Type set num_order = 11 where id = 15;

