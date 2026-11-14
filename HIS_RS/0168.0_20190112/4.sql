ALTER TABLE HIS_MEST_PERIOD_MATY  
MODIFY (INVENTORY_AMOUNT NULL);

ALTER TABLE HIS_MEST_PERIOD_METY  
MODIFY (INVENTORY_AMOUNT NULL);

ALTER TABLE HIS_MEST_PERIOD_BLTY  
MODIFY (INVENTORY_AMOUNT NULL);

ALTER TABLE HIS_TREATMENT 
ADD (HOSPITALIZATION_REASON VARCHAR2(200) );

COMMENT ON COLUMN HIS_TREATMENT.HOSPITALIZATION_REASON IS 'Ly do nhap vien (copy tu exam_service_req)';

alter table HIS_TREATMENT modify (DOCTOR_LOGINNAME invisible);
alter table HIS_TREATMENT modify (DOCTOR_USERNAME invisible);
alter table HIS_TREATMENT modify (END_LOGINNAME invisible);
alter table HIS_TREATMENT modify (END_USERNAME invisible);
alter table HIS_TREATMENT modify (END_ROOM_ID invisible);
alter table HIS_TREATMENT modify (END_DEPARTMENT_ID invisible);
alter table HIS_TREATMENT modify (END_CODE invisible);
alter table HIS_TREATMENT modify (EXTRA_END_CODE invisible);
alter table HIS_TREATMENT modify (IS_END_CODE_REQUEST invisible);
alter table HIS_TREATMENT modify (TREATMENT_DAY_COUNT invisible);
alter table HIS_TREATMENT modify (TREATMENT_RESULT_ID invisible);
alter table HIS_TREATMENT modify (TREATMENT_END_TYPE_ID invisible);
alter table HIS_TREATMENT modify (ADVISE invisible);
alter table HIS_TREATMENT modify (APPOINTMENT_TIME invisible);
alter table HIS_TREATMENT modify (APPOINTMENT_DESC invisible);
alter table HIS_TREATMENT modify (APPOINTMENT_CODE invisible);
alter table HIS_TREATMENT modify (OUT_DATE invisible);
alter table HIS_TREATMENT modify (OUT_CODE invisible);
alter table HIS_TREATMENT modify (IS_OUT_CODE_REQUEST invisible);
alter table HIS_TREATMENT modify (IS_CHRONIC invisible);
alter table HIS_TREATMENT modify (IS_YDT_UPLOAD invisible);
alter table HIS_TREATMENT modify (OWE_TYPE_ID invisible);
alter table HIS_TREATMENT modify (OWE_MODIFY_TIME invisible);
alter table HIS_TREATMENT modify (PROGRAM_ID invisible);
alter table HIS_TREATMENT modify (STORE_TIME invisible);
alter table HIS_TREATMENT modify (DATA_STORE_ID invisible);
alter table HIS_TREATMENT modify (STORE_CODE invisible);
alter table HIS_TREATMENT modify (IS_NOT_CHECK_LHMP invisible);
alter table HIS_TREATMENT modify (IS_NOT_CHECK_LHSP invisible);
alter table HIS_TREATMENT modify (TDL_HEIN_CARD_NUMBER invisible);
alter table HIS_TREATMENT modify (JSON_PRINT_ID invisible);
alter table HIS_TREATMENT modify (JSON_FORM_ID invisible);
alter table HIS_TREATMENT modify (IS_EMERGENCY invisible);
alter table HIS_TREATMENT modify (EMERGENCY_WTIME_ID invisible);
alter table HIS_TREATMENT modify (KSK_ORDER invisible);
alter table HIS_TREATMENT modify (TDL_KSK_CONTRACT_ID invisible);
alter table HIS_TREATMENT modify (CLINICAL_NOTE invisible);
alter table HIS_TREATMENT modify (SUBCLINICAL_RESULT invisible);
alter table HIS_TREATMENT modify (TREATMENT_DIRECTION invisible);
alter table HIS_TREATMENT modify (TREATMENT_METHOD invisible);
alter table HIS_TREATMENT modify (PATIENT_CONDITION invisible);
alter table HIS_TREATMENT modify (MEDI_ORG_CODE invisible);
alter table HIS_TREATMENT modify (MEDI_ORG_NAME invisible);
alter table HIS_TREATMENT modify (TRAN_PATI_FORM_ID invisible);
alter table HIS_TREATMENT modify (TRAN_PATI_REASON_ID invisible);
alter table HIS_TREATMENT modify (TRAN_PATI_TECH_ID invisible);
alter table HIS_TREATMENT modify (USED_MEDICINE invisible);
alter table HIS_TREATMENT modify (TRANSPORT_VEHICLE invisible);
alter table HIS_TREATMENT modify (TRANSPORTER invisible);
alter table HIS_TREATMENT modify (IS_TRANSFER_IN invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_MEDI_ORG_CODE invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_MEDI_ORG_NAME invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_CODE invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_ICD_ID__DELETE invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_ICD_CODE invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_ICD_NAME invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_CMKT invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_FORM_ID invisible);
alter table HIS_TREATMENT modify (TRANSFER_IN_REASON_ID invisible);
alter table HIS_TREATMENT modify (SICK_LEAVE_DAY invisible);
alter table HIS_TREATMENT modify (SICK_LEAVE_FROM invisible);
alter table HIS_TREATMENT modify (SICK_LEAVE_TO invisible);
alter table HIS_TREATMENT modify (DEATH_TIME invisible);
alter table HIS_TREATMENT modify (DEATH_CAUSE_ID invisible);
alter table HIS_TREATMENT modify (DEATH_WITHIN_ID invisible);
alter table HIS_TREATMENT modify (DEATH_PLACE invisible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_TYPE invisible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_NUMBER invisible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_PLACE invisible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_DATE invisible);
alter table HIS_TREATMENT modify (MAIN_CAUSE invisible);
alter table HIS_TREATMENT modify (SURGERY invisible);
alter table HIS_TREATMENT modify (IS_HAS_AUPOPSY invisible);
alter table HIS_TREATMENT modify (TDL_FIRST_EXAM_ROOM_ID invisible);
alter table HIS_TREATMENT modify (TDL_TREATMENT_TYPE_ID invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_TYPE_ID invisible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_CODE invisible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_NAME invisible);
alter table HIS_TREATMENT modify (XML4210_URL invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_CODE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_FIRST_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_LAST_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_DOB invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_IS_HAS_NOT_DAY_DOB invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_AVATAR_URL invisible);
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
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_TYPE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_NAME invisible);
alter table HIS_TREATMENT modify (DOCTOR_LOGINNAME visible);
alter table HIS_TREATMENT modify (DOCTOR_USERNAME visible);
alter table HIS_TREATMENT modify (END_LOGINNAME visible);
alter table HIS_TREATMENT modify (END_USERNAME visible);
alter table HIS_TREATMENT modify (END_ROOM_ID visible);
alter table HIS_TREATMENT modify (END_DEPARTMENT_ID visible);
alter table HIS_TREATMENT modify (END_CODE visible);
alter table HIS_TREATMENT modify (EXTRA_END_CODE visible);
alter table HIS_TREATMENT modify (IS_END_CODE_REQUEST visible);
alter table HIS_TREATMENT modify (TREATMENT_DAY_COUNT visible);
alter table HIS_TREATMENT modify (TREATMENT_RESULT_ID visible);
alter table HIS_TREATMENT modify (TREATMENT_END_TYPE_ID visible);
alter table HIS_TREATMENT modify (ADVISE visible);
alter table HIS_TREATMENT modify (APPOINTMENT_TIME visible);
alter table HIS_TREATMENT modify (APPOINTMENT_DESC visible);
alter table HIS_TREATMENT modify (APPOINTMENT_CODE visible);
alter table HIS_TREATMENT modify (OUT_DATE visible);
alter table HIS_TREATMENT modify (OUT_CODE visible);
alter table HIS_TREATMENT modify (IS_OUT_CODE_REQUEST visible);
alter table HIS_TREATMENT modify (IS_CHRONIC visible);
alter table HIS_TREATMENT modify (IS_YDT_UPLOAD visible);
alter table HIS_TREATMENT modify (OWE_TYPE_ID visible);
alter table HIS_TREATMENT modify (OWE_MODIFY_TIME visible);
alter table HIS_TREATMENT modify (PROGRAM_ID visible);
alter table HIS_TREATMENT modify (STORE_TIME visible);
alter table HIS_TREATMENT modify (DATA_STORE_ID visible);
alter table HIS_TREATMENT modify (STORE_CODE visible);
alter table HIS_TREATMENT modify (IS_NOT_CHECK_LHMP visible);
alter table HIS_TREATMENT modify (IS_NOT_CHECK_LHSP visible);
alter table HIS_TREATMENT modify (TDL_HEIN_CARD_NUMBER visible);
alter table HIS_TREATMENT modify (JSON_PRINT_ID visible);
alter table HIS_TREATMENT modify (JSON_FORM_ID visible);
alter table HIS_TREATMENT modify (IS_EMERGENCY visible);
alter table HIS_TREATMENT modify (EMERGENCY_WTIME_ID visible);
alter table HIS_TREATMENT modify (KSK_ORDER visible);
alter table HIS_TREATMENT modify (TDL_KSK_CONTRACT_ID visible);
alter table HIS_TREATMENT modify (CLINICAL_NOTE visible);
alter table HIS_TREATMENT modify (SUBCLINICAL_RESULT visible);
alter table HIS_TREATMENT modify (TREATMENT_DIRECTION visible);
alter table HIS_TREATMENT modify (TREATMENT_METHOD visible);
alter table HIS_TREATMENT modify (PATIENT_CONDITION visible);
alter table HIS_TREATMENT modify (MEDI_ORG_CODE visible);
alter table HIS_TREATMENT modify (MEDI_ORG_NAME visible);
alter table HIS_TREATMENT modify (TRAN_PATI_FORM_ID visible);
alter table HIS_TREATMENT modify (TRAN_PATI_REASON_ID visible);
alter table HIS_TREATMENT modify (TRAN_PATI_TECH_ID visible);
alter table HIS_TREATMENT modify (USED_MEDICINE visible);
alter table HIS_TREATMENT modify (TRANSPORT_VEHICLE visible);
alter table HIS_TREATMENT modify (TRANSPORTER visible);
alter table HIS_TREATMENT modify (IS_TRANSFER_IN visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_MEDI_ORG_CODE visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_MEDI_ORG_NAME visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_CODE visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_ICD_ID__DELETE visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_ICD_CODE visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_ICD_NAME visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_CMKT visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_FORM_ID visible);
alter table HIS_TREATMENT modify (TRANSFER_IN_REASON_ID visible);
alter table HIS_TREATMENT modify (SICK_LEAVE_DAY visible);
alter table HIS_TREATMENT modify (SICK_LEAVE_FROM visible);
alter table HIS_TREATMENT modify (SICK_LEAVE_TO visible);
alter table HIS_TREATMENT modify (DEATH_TIME visible);
alter table HIS_TREATMENT modify (DEATH_CAUSE_ID visible);
alter table HIS_TREATMENT modify (DEATH_WITHIN_ID visible);
alter table HIS_TREATMENT modify (DEATH_PLACE visible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_TYPE visible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_NUMBER visible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_PLACE visible);
alter table HIS_TREATMENT modify (DEATH_DOCUMENT_DATE visible);
alter table HIS_TREATMENT modify (MAIN_CAUSE visible);
alter table HIS_TREATMENT modify (SURGERY visible);
alter table HIS_TREATMENT modify (IS_HAS_AUPOPSY visible);
alter table HIS_TREATMENT modify (TDL_FIRST_EXAM_ROOM_ID visible);
alter table HIS_TREATMENT modify (TDL_TREATMENT_TYPE_ID visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_TYPE_ID visible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_CODE visible);
alter table HIS_TREATMENT modify (TDL_HEIN_MEDI_ORG_NAME visible);
alter table HIS_TREATMENT modify (XML4210_URL visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_CODE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_FIRST_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_LAST_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_DOB visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_IS_HAS_NOT_DAY_DOB visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_AVATAR_URL visible);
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
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_TYPE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_NAME visible);


ALTER TABLE HIS_ACCIDENT_HURT 
ADD (TREATMENT_INFO VARCHAR2(4000) );

COMMENT ON COLUMN HIS_ACCIDENT_HURT.TREATMENT_INFO IS 'Thong tin dieu tri';

CREATE OR REPLACE VIEW V_HIS_ACCIDENT_HURT
AS SELECT ACHU.*,
AHTY.ACCIDENT_HURT_TYPE_CODE,AHTY.ACCIDENT_HURT_TYPE_NAME,AHTY.BHYT_CODE,
TREA.TREATMENT_CODE,TREA.PATIENT_ID,TREA.TDL_PATIENT_CODE,TREA.TDL_PATIENT_FIRST_NAME,TREA.TDL_PATIENT_LAST_NAME,TREA.TDL_PATIENT_NAME,TREA.TDL_PATIENT_DOB,TREA.TDL_PATIENT_GENDER_NAME,TREA.TDL_PATIENT_ADDRESS,
TREA.IN_TIME,TREA.OUT_TIME,TREA.HOSPITALIZATION_REASON,TREA.ICD_CODE,TREA.ICD_NAME,TREA.ICD_SUB_CODE,TREA.ICD_TEXT,
ACBP.ACCIDENT_BODY_PART_CODE,ACBP.ACCIDENT_BODY_PART_NAME,
ACLO.ACCIDENT_LOCATION_CODE,ACLO.ACCIDENT_LOCATION_NAME,
ACPO.ACCIDENT_POISON_CODE,ACPO.ACCIDENT_POISON_NAME,
ACVE.ACCIDENT_VEHICLE_CODE,ACVE.ACCIDENT_VEHICLE_NAME,
ACHE.ACCIDENT_HELMET_CODE,ACHE.ACCIDENT_HELMET_NAME,
ACRE.ACCIDENT_RESULT_CODE,ACRE.ACCIDENT_RESULT_NAME,
ACCA.ACCIDENT_CARE_CODE,ACCA.ACCIDENT_CARE_NAME,
ROOM.ROOM_CODE,ROOM.ROOM_NAME,
DEP.DEPARTMENT_CODE,DEP.DEPARTMENT_NAME
FROM HIS_ACCIDENT_HURT ACHU
JOIN HIS_ACCIDENT_HURT_TYPE AHTY ON ACHU.ACCIDENT_HURT_TYPE_ID = AHTY.ID
JOIN HIS_TREATMENT TREA ON ACHU.TREATMENT_ID = TREA.ID
LEFT JOIN HIS_ACCIDENT_BODY_PART ACBP ON ACHU.ACCIDENT_BODY_PART_ID = ACBP.ID
LEFT JOIN HIS_ACCIDENT_LOCATION ACLO ON ACHU.ACCIDENT_LOCATION_ID = ACLO.ID
LEFT JOIN HIS_ACCIDENT_POISON ACPO ON ACHU.ACCIDENT_POISON_ID = ACPO.ID
LEFT JOIN HIS_ACCIDENT_VEHICLE ACVE ON ACHU.ACCIDENT_VEHICLE_ID = ACVE.ID
LEFT JOIN HIS_ACCIDENT_HELMET ACHE ON ACHU.ACCIDENT_HELMET_ID = ACHE.ID
LEFT JOIN HIS_ACCIDENT_RESULT ACRE ON ACHU.ACCIDENT_RESULT_ID = ACRE.ID
LEFT JOIN HIS_ACCIDENT_CARE ACCA ON ACHU.ACCIDENT_CARE_ID = ACCA.ID
LEFT JOIN V_HIS_ROOM ROOM ON ROOM.ID = ACHU.EXECUTE_ROOM_ID
LEFT JOIN HIS_DEPARTMENT DEP ON DEP.ID = ACHU.EXECUTE_DEPARTMENT_ID;

ALTER VIEW V_HIS_ACCIDENT_HURT
ADD CONSTRAINT V_HIS_ACCIDENT_HURT_ PRIMARY KEY 
(
  ID 
)
DISABLE;

