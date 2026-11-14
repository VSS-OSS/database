CREATE OR REPLACE VIEW V_HIS_DATA_STORE
AS SELECT DAST.*,
ROOM.DEPARTMENT_ID,ROOM.ROOM_TYPE_ID,ROOM.IS_PAUSE,
ROTY.ROOM_TYPE_CODE,ROTY.ROOM_TYPE_NAME,
DEPA.DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME,DEPA.G_CODE,
DSPA.DATA_STORE_CODE AS PARENT_CODE,DSPA.DATA_STORE_NAME AS PARENT_NAME,
(SELECT COUNT(1) FROM HIS_TREATMENT A WHERE A.DATA_STORE_ID = DAST.ID) AS TREATMENT_COUNT
FROM HIS_DATA_STORE DAST
JOIN HIS_ROOM ROOM ON DAST.ROOM_ID = ROOM.ID
JOIN HIS_ROOM_TYPE ROTY ON ROOM.ROOM_TYPE_ID = ROTY.ID
JOIN HIS_DEPARTMENT DEPA ON ROOM.DEPARTMENT_ID = DEPA.ID
LEFT JOIN HIS_DATA_STORE DSPA ON DAST.PARENT_ID = DSPA.ID;

ALTER VIEW V_HIS_DATA_STORE
ADD CONSTRAINT V_HIS_DATA_STORE_ PRIMARY KEY 
(
  ID 
)
DISABLE;

ALTER TABLE HIS_SERE_SERV_EXT 
DROP COLUMN EXECUTE_TIME;

ALTER TABLE HIS_SERE_SERV_EXT 
ADD (BEGIN_TIME NUMBER(14) );

ALTER TABLE HIS_SERE_SERV_EXT 
ADD (END_TIME NUMBER(14) );

ALTER TABLE "HIS_RS"."HIS_SERE_SERV_EXT" ADD CONSTRAINT "HIS_SERE_SERV_EXT_CHK1" CHECK (LENGTH(BEGIN_TIME) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_SERE_SERV_EXT" ADD CONSTRAINT "HIS_SERE_SERV_EXT_CHK2" CHECK (LENGTH(END_TIME) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_SERE_SERV_EXT" ADD CONSTRAINT "HIS_SERE_SERV_EXT_CHK3" CHECK (BEGIN_TIME <= END_TIME) ENABLE;

alter table HIS_SERE_SERV modify (VIR_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_PRICE_NO_ADD_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_PRICE_NO_EXPEND invisible);
alter table HIS_SERE_SERV modify (VIR_HEIN_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_PATIENT_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_PATIENT_PRICE_BHYT invisible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PRICE_NO_ADD_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PRICE_NO_EXPEND invisible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_HEIN_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PATIENT_PRICE invisible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PATIENT_PRICE_BHYT invisible);
alter table HIS_SERE_SERV modify (TDL_INTRUCTION_TIME invisible);
alter table HIS_SERE_SERV modify (TDL_INTRUCTION_DATE invisible);
alter table HIS_SERE_SERV modify (TDL_PATIENT_ID invisible);
alter table HIS_SERE_SERV modify (TDL_TREATMENT_ID invisible);
alter table HIS_SERE_SERV modify (TDL_TREATMENT_CODE invisible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_CODE invisible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_NAME invisible);
alter table HIS_SERE_SERV modify (TDL_HEIN_SERVICE_BHYT_CODE invisible);
alter table HIS_SERE_SERV modify (TDL_HEIN_SERVICE_BHYT_NAME invisible);
alter table HIS_SERE_SERV modify (TDL_HEIN_ORDER invisible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_TYPE_ID invisible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_UNIT_ID invisible);
alter table HIS_SERE_SERV modify (TDL_HEIN_SERVICE_TYPE_ID invisible);
alter table HIS_SERE_SERV modify (TDL_ACTIVE_INGR_BHYT_CODE invisible);
alter table HIS_SERE_SERV modify (TDL_ACTIVE_INGR_BHYT_NAME invisible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_CONCENTRA invisible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_BID_NUM_ORDER invisible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_REGISTER_NUMBER invisible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_PACKAGE_NUMBER invisible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_REQ_CODE invisible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_ROOM_ID invisible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_DEPARTMENT_ID invisible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_LOGINNAME invisible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_USERNAME invisible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_ROOM_ID invisible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_DEPARTMENT_ID invisible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_BRANCH_ID invisible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_GROUP_ID invisible);
alter table HIS_SERE_SERV modify (TDL_SPECIALITY_CODE invisible);
alter table HIS_SERE_SERV modify (INVOICE_ID invisible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_REQ_TYPE_ID invisible);
alter table HIS_SERE_SERV modify (TDL_HST_BHYT_CODE invisible);
alter table HIS_SERE_SERV modify (TDL_PACS_TYPE_CODE invisible);
alter table HIS_SERE_SERV modify (TDL_IS_MAIN_EXAM invisible);

alter table HIS_SERE_SERV modify (VIR_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_PRICE_NO_ADD_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_PRICE_NO_EXPEND visible);
alter table HIS_SERE_SERV modify (VIR_HEIN_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_PATIENT_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_PATIENT_PRICE_BHYT visible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PRICE_NO_ADD_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PRICE_NO_EXPEND visible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_HEIN_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PATIENT_PRICE visible);
alter table HIS_SERE_SERV modify (VIR_TOTAL_PATIENT_PRICE_BHYT visible);
alter table HIS_SERE_SERV modify (TDL_INTRUCTION_TIME visible);
alter table HIS_SERE_SERV modify (TDL_INTRUCTION_DATE visible);
alter table HIS_SERE_SERV modify (TDL_PATIENT_ID visible);
alter table HIS_SERE_SERV modify (TDL_TREATMENT_ID visible);
alter table HIS_SERE_SERV modify (TDL_TREATMENT_CODE visible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_CODE visible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_NAME visible);
alter table HIS_SERE_SERV modify (TDL_HEIN_SERVICE_BHYT_CODE visible);
alter table HIS_SERE_SERV modify (TDL_HEIN_SERVICE_BHYT_NAME visible);
alter table HIS_SERE_SERV modify (TDL_HEIN_ORDER visible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_TYPE_ID visible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_UNIT_ID visible);
alter table HIS_SERE_SERV modify (TDL_HEIN_SERVICE_TYPE_ID visible);
alter table HIS_SERE_SERV modify (TDL_ACTIVE_INGR_BHYT_CODE visible);
alter table HIS_SERE_SERV modify (TDL_ACTIVE_INGR_BHYT_NAME visible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_CONCENTRA visible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_BID_NUM_ORDER visible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_REGISTER_NUMBER visible);
alter table HIS_SERE_SERV modify (TDL_MEDICINE_PACKAGE_NUMBER visible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_REQ_CODE visible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_ROOM_ID visible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_DEPARTMENT_ID visible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_LOGINNAME visible);
alter table HIS_SERE_SERV modify (TDL_REQUEST_USERNAME visible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_ROOM_ID visible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_DEPARTMENT_ID visible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_BRANCH_ID visible);
alter table HIS_SERE_SERV modify (TDL_EXECUTE_GROUP_ID visible);
alter table HIS_SERE_SERV modify (TDL_SPECIALITY_CODE visible);
alter table HIS_SERE_SERV modify (TDL_SERVICE_REQ_TYPE_ID visible);
alter table HIS_SERE_SERV modify (TDL_HST_BHYT_CODE visible);
alter table HIS_SERE_SERV modify (TDL_PACS_TYPE_CODE visible);
alter table HIS_SERE_SERV modify (TDL_IS_MAIN_EXAM visible);
alter table HIS_SERE_SERV modify (INVOICE_ID visible);

alter table HIS_TREATMENT modify (MAIN_CAUSE invisible);
alter table HIS_TREATMENT modify (SURGERY invisible);
alter table HIS_TREATMENT modify (TDL_FIRST_EXAM_ROOM_ID invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_CODE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_FIRST_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_LAST_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_DOB invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_IS_HAS_NOT_DAY_DOB invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_ADDRESS invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_GENDER_ID invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_GENDER_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_CAREER_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_WORK_PLACE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_WORK_PLACE_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_DISTRICT_CODE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_PROVINCE_CODE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_MILITARY_RANK_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NATIONAL_NAME invisible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_CODE invisible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_NAME invisible);
alter table HIS_TREATMENT modify (NOT_CHECK_LHMP_REASON invisible);

alter table HIS_TREATMENT modify (MAIN_CAUSE visible);
alter table HIS_TREATMENT modify (SURGERY visible);
alter table HIS_TREATMENT modify (NOT_CHECK_LHMP_REASON visible);
alter table HIS_TREATMENT modify (TDL_FIRST_EXAM_ROOM_ID visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_CODE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_FIRST_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_LAST_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_DOB visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_IS_HAS_NOT_DAY_DOB visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_ADDRESS visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_GENDER_ID visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_GENDER_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_CAREER_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_WORK_PLACE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_WORK_PLACE_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_DISTRICT_CODE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_PROVINCE_CODE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_MILITARY_RANK_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NATIONAL_NAME visible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_CODE visible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_NAME visible);


alter table HIS_SERVICE_REQ modify (HOSPITALIZATION_REASON invisible);
alter table HIS_SERVICE_REQ modify (PATHOLOGICAL_PROCESS invisible);
alter table HIS_SERVICE_REQ modify (PATHOLOGICAL_HISTORY invisible);
alter table HIS_SERVICE_REQ modify (PATHOLOGICAL_HISTORY_FAMILY invisible);
alter table HIS_SERVICE_REQ modify (FULL_EXAM invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_CIRCULATION invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_RESPIRATORY invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_DIGESTION invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_KIDNEY_UROLOGY invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NEUROLOGICAL invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MUSCLE_BONE invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_ENT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_STOMATOLOGY invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OEND invisible);
alter table HIS_SERVICE_REQ modify (SICK_DAY invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MENTAL invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OBSTETRIC invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NUTRITION invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MOTION invisible);
alter table HIS_SERVICE_REQ modify (NEXT_TREATMENT_INSTRUCTION invisible);
alter table HIS_SERVICE_REQ modify (SUBCLINICAL invisible);
alter table HIS_SERVICE_REQ modify (TREATMENT_INSTRUCTION invisible);
alter table HIS_SERVICE_REQ modify (NOTE invisible);
alter table HIS_SERVICE_REQ modify (TDL_TREATMENT_CODE invisible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_CARD_NUMBER invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_ID invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_CODE invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_FIRST_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_LAST_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_DOB invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_IS_HAS_NOT_DAY_DOB invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_ADDRESS invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_GENDER_ID invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_GENDER_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_CAREER_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_WORK_PLACE invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_WORK_PLACE_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_DISTRICT_CODE invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_PROVINCE_CODE invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_MILITARY_RANK_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NATIONAL_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_CODE invisible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_NAME invisible);
alter table HIS_SERVICE_REQ modify (HOSPITALIZATION_REASON visible);
alter table HIS_SERVICE_REQ modify (PATHOLOGICAL_PROCESS visible);
alter table HIS_SERVICE_REQ modify (PATHOLOGICAL_HISTORY visible);
alter table HIS_SERVICE_REQ modify (PATHOLOGICAL_HISTORY_FAMILY visible);
alter table HIS_SERVICE_REQ modify (FULL_EXAM visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_CIRCULATION visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_RESPIRATORY visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_DIGESTION visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_KIDNEY_UROLOGY visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NEUROLOGICAL visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MUSCLE_BONE visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_ENT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_STOMATOLOGY visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OEND visible);
alter table HIS_SERVICE_REQ modify (SICK_DAY visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MENTAL visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OBSTETRIC visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NUTRITION visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MOTION visible);
alter table HIS_SERVICE_REQ modify (NEXT_TREATMENT_INSTRUCTION visible);
alter table HIS_SERVICE_REQ modify (SUBCLINICAL visible);
alter table HIS_SERVICE_REQ modify (TREATMENT_INSTRUCTION visible);
alter table HIS_SERVICE_REQ modify (NOTE visible);
alter table HIS_SERVICE_REQ modify (TDL_TREATMENT_CODE visible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_CARD_NUMBER visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_ID visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_CODE visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_FIRST_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_LAST_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_DOB visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_IS_HAS_NOT_DAY_DOB visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_ADDRESS visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_GENDER_ID visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_GENDER_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_CAREER_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_WORK_PLACE visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_WORK_PLACE_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_DISTRICT_CODE visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_PROVINCE_CODE visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_MILITARY_RANK_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NATIONAL_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_CODE visible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_NAME visible);

