ALTER TABLE HIS_TREATMENT 
ADD (ICD_CAUSE_CODE VARCHAR2(10) );

ALTER TABLE HIS_TREATMENT 
ADD (ICD_CAUSE_NAME VARCHAR2(500) );

ALTER TABLE HIS_SERVICE_REQ 
ADD (ICD_CAUSE_CODE VARCHAR2(10) );

ALTER TABLE HIS_SERVICE_REQ 
ADD (ICD_CAUSE_NAME VARCHAR2(500) );

alter table HIS_TREATMENT modify (IS_HOLD_BHYT_CARD invisible);
alter table HIS_TREATMENT modify (IS_AUTO_DISCOUNT invisible);
alter table HIS_TREATMENT modify (AUTO_DISCOUNT_RATIO invisible);
alter table HIS_TREATMENT modify (FEE_LOCK_TIME invisible);
alter table HIS_TREATMENT modify (FEE_LOCK_ORDER invisible);
alter table HIS_TREATMENT modify (FEE_LOCK_ROOM_ID invisible);
alter table HIS_TREATMENT modify (FEE_LOCK_DEPARTMENT_ID invisible);
alter table HIS_TREATMENT modify (IN_TIME invisible);
alter table HIS_TREATMENT modify (IN_DATE invisible);
alter table HIS_TREATMENT modify (CLINICAL_IN_TIME invisible);
alter table HIS_TREATMENT modify (OUT_TIME invisible);
alter table HIS_TREATMENT modify (IS_IN_CODE_REQUEST invisible);
alter table HIS_TREATMENT modify (IN_CODE invisible);
alter table HIS_TREATMENT modify (IN_ROOM_ID invisible);
alter table HIS_TREATMENT modify (IN_DEPARTMENT_ID invisible);
alter table HIS_TREATMENT modify (IN_LOGINNAME invisible);
alter table HIS_TREATMENT modify (IN_USERNAME invisible);
alter table HIS_TREATMENT modify (IN_TREATMENT_TYPE_ID invisible);
alter table HIS_TREATMENT modify (IN_ICD_ID__DELETE invisible);
alter table HIS_TREATMENT modify (IN_ICD_CODE invisible);
alter table HIS_TREATMENT modify (IN_ICD_NAME invisible);
alter table HIS_TREATMENT modify (IN_ICD_SUB_CODE invisible);
alter table HIS_TREATMENT modify (IN_ICD_TEXT invisible);
alter table HIS_TREATMENT modify (HOSPITALIZATION_REASON invisible);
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
alter table HIS_TREATMENT modify (TREATMENT_END_TYPE_EXT_ID invisible);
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
alter table HIS_TREATMENT modify (HRM_KSK_CODE invisible);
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
alter table HIS_TREATMENT modify (FUND_ID invisible);
alter table HIS_TREATMENT modify (FUND_NUMBER invisible);
alter table HIS_TREATMENT modify (FUND_FROM_TIME invisible);
alter table HIS_TREATMENT modify (FUND_TO_TIME invisible);
alter table HIS_TREATMENT modify (FUND_ISSUE_TIME invisible);
alter table HIS_TREATMENT modify (FUND_TYPE_NAME invisible);
alter table HIS_TREATMENT modify (FUND_COMPANY_NAME invisible);
alter table HIS_TREATMENT modify (FUND_BUDGET invisible);
alter table HIS_TREATMENT modify (FUND_PAY_TIME invisible);
alter table HIS_TREATMENT modify (FUND_SEND_FILE_TIME invisible);
alter table HIS_TREATMENT modify (FUND_CUSTOMER_NAME invisible);
alter table HIS_TREATMENT modify (IS_INTEGRATE_HIS_SENT invisible);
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
alter table HIS_TREATMENT modify (TDL_PATIENT_COMMUNE_CODE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_MILITARY_RANK_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NATIONAL_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_TYPE invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_NAME invisible);
alter table HIS_TREATMENT modify (IS_HOLD_BHYT_CARD visible);
alter table HIS_TREATMENT modify (IS_AUTO_DISCOUNT visible);
alter table HIS_TREATMENT modify (AUTO_DISCOUNT_RATIO visible);
alter table HIS_TREATMENT modify (FEE_LOCK_TIME visible);
alter table HIS_TREATMENT modify (FEE_LOCK_ORDER visible);
alter table HIS_TREATMENT modify (FEE_LOCK_ROOM_ID visible);
alter table HIS_TREATMENT modify (FEE_LOCK_DEPARTMENT_ID visible);
alter table HIS_TREATMENT modify (IN_TIME visible);
alter table HIS_TREATMENT modify (IN_DATE visible);
alter table HIS_TREATMENT modify (CLINICAL_IN_TIME visible);
alter table HIS_TREATMENT modify (OUT_TIME visible);
alter table HIS_TREATMENT modify (IS_IN_CODE_REQUEST visible);
alter table HIS_TREATMENT modify (IN_CODE visible);
alter table HIS_TREATMENT modify (IN_ROOM_ID visible);
alter table HIS_TREATMENT modify (IN_DEPARTMENT_ID visible);
alter table HIS_TREATMENT modify (IN_LOGINNAME visible);
alter table HIS_TREATMENT modify (IN_USERNAME visible);
alter table HIS_TREATMENT modify (IN_TREATMENT_TYPE_ID visible);
alter table HIS_TREATMENT modify (IN_ICD_ID__DELETE visible);
alter table HIS_TREATMENT modify (IN_ICD_CODE visible);
alter table HIS_TREATMENT modify (IN_ICD_NAME visible);
alter table HIS_TREATMENT modify (IN_ICD_SUB_CODE visible);
alter table HIS_TREATMENT modify (IN_ICD_TEXT visible);
alter table HIS_TREATMENT modify (HOSPITALIZATION_REASON visible);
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
alter table HIS_TREATMENT modify (TREATMENT_END_TYPE_EXT_ID visible);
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
alter table HIS_TREATMENT modify (HRM_KSK_CODE visible);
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
alter table HIS_TREATMENT modify (FUND_ID visible);
alter table HIS_TREATMENT modify (FUND_NUMBER visible);
alter table HIS_TREATMENT modify (FUND_FROM_TIME visible);
alter table HIS_TREATMENT modify (FUND_TO_TIME visible);
alter table HIS_TREATMENT modify (FUND_ISSUE_TIME visible);
alter table HIS_TREATMENT modify (FUND_TYPE_NAME visible);
alter table HIS_TREATMENT modify (FUND_COMPANY_NAME visible);
alter table HIS_TREATMENT modify (FUND_BUDGET visible);
alter table HIS_TREATMENT modify (FUND_PAY_TIME visible);
alter table HIS_TREATMENT modify (FUND_SEND_FILE_TIME visible);
alter table HIS_TREATMENT modify (FUND_CUSTOMER_NAME visible);
alter table HIS_TREATMENT modify (IS_INTEGRATE_HIS_SENT visible);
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
alter table HIS_TREATMENT modify (TDL_PATIENT_COMMUNE_CODE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_MILITARY_RANK_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NATIONAL_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_TYPE visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_RELATIVE_NAME visible);

alter table HIS_SERVICE_REQ modify (NUM_ORDER invisible);
alter table HIS_SERVICE_REQ modify (ESTIMATE_TIME_FROM invisible);
alter table HIS_SERVICE_REQ modify (ESTIMATE_TIME_TO invisible);
alter table HIS_SERVICE_REQ modify (IS_HOLD_ORDER invisible);
alter table HIS_SERVICE_REQ modify (PRIORITY invisible);
alter table HIS_SERVICE_REQ modify (TRACKING_ID invisible);
alter table HIS_SERVICE_REQ modify (PARENT_ID invisible);
alter table HIS_SERVICE_REQ modify (PREVIOUS_SERVICE_REQ_ID invisible);
alter table HIS_SERVICE_REQ modify (TREATMENT_TYPE_ID invisible);
alter table HIS_SERVICE_REQ modify (IS_WAIT_CHILD invisible);
alter table HIS_SERVICE_REQ modify (DHST_ID invisible);
alter table HIS_SERVICE_REQ modify (EXECUTE_GROUP_ID invisible);
alter table HIS_SERVICE_REQ modify (ASSIGN_REASON_ID invisible);
alter table HIS_SERVICE_REQ modify (IS_NOT_REQUIRE_FEE invisible);
alter table HIS_SERVICE_REQ modify (IS_NO_EXECUTE invisible);
alter table HIS_SERVICE_REQ modify (CALL_COUNT invisible);
alter table HIS_SERVICE_REQ modify (JSON_PRINT_ID invisible);
alter table HIS_SERVICE_REQ modify (JSON_FORM_ID invisible);
alter table HIS_SERVICE_REQ modify (DESCRIPTION invisible);
alter table HIS_SERVICE_REQ modify (SESSION_CODE invisible);
alter table HIS_SERVICE_REQ modify (IS_EMERGENCY invisible);
alter table HIS_SERVICE_REQ modify (IS_NOT_SHOW_MATERIAL_TRACKING invisible);
alter table HIS_SERVICE_REQ modify (IS_NOT_SHOW_MEDICINE_TRACKING invisible);
alter table HIS_SERVICE_REQ modify (BARCODE invisible);
alter table HIS_SERVICE_REQ modify (SAMPLE_ROOM_ID invisible);
alter table HIS_SERVICE_REQ modify (LIS_STT_ID invisible);
alter table HIS_SERVICE_REQ modify (IS_SENT_EXT invisible);
alter table HIS_SERVICE_REQ modify (IS_UPDATED_EXT invisible);
alter table HIS_SERVICE_REQ modify (IS_INFORM_RESULT_BY_SMS invisible);
alter table HIS_SERVICE_REQ modify (PACS_STT_ID invisible);
alter table HIS_SERVICE_REQ modify (PAAN_POSITION_ID invisible);
alter table HIS_SERVICE_REQ modify (PAAN_LIQUID_ID invisible);
alter table HIS_SERVICE_REQ modify (LIQUID_TIME invisible);
alter table HIS_SERVICE_REQ modify (ECG_BEFORE invisible);
alter table HIS_SERVICE_REQ modify (ECG_AFTER invisible);
alter table HIS_SERVICE_REQ modify (RESPIRATORY_BEFORE invisible);
alter table HIS_SERVICE_REQ modify (RESPIRATORY_AFTER invisible);
alter table HIS_SERVICE_REQ modify (SYMPTOM_BEFORE invisible);
alter table HIS_SERVICE_REQ modify (SYMPTOM_AFTER invisible);
alter table HIS_SERVICE_REQ modify (ADVISE invisible);
alter table HIS_SERVICE_REQ modify (REHA_SUM_ID invisible);
alter table HIS_SERVICE_REQ modify (PRESCRIPTION_TYPE_ID invisible);
alter table HIS_SERVICE_REQ modify (USE_TIME invisible);
alter table HIS_SERVICE_REQ modify (USE_TIME_TO invisible);
alter table HIS_SERVICE_REQ modify (REMEDY_COUNT invisible);
alter table HIS_SERVICE_REQ modify (IS_MAIN_EXAM invisible);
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
alter table HIS_SERVICE_REQ modify (PART_EXAM_EAR invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NOSE invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_THROAT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_STOMATOLOGY invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE_TENSION_LEFT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE_TENSION_RIGHT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_LEFT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_RIGHT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_GLASS_LEFT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_GLASS_RIGHT invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OEND invisible);
alter table HIS_SERVICE_REQ modify (SICK_DAY invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MENTAL invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OBSTETRIC invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NUTRITION invisible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MOTION invisible);
alter table HIS_SERVICE_REQ modify (NEXT_TREAT_INTR_CODE invisible);
alter table HIS_SERVICE_REQ modify (NEXT_TREATMENT_INSTRUCTION invisible);
alter table HIS_SERVICE_REQ modify (SUBCLINICAL invisible);
alter table HIS_SERVICE_REQ modify (TREATMENT_INSTRUCTION invisible);
alter table HIS_SERVICE_REQ modify (NOTE invisible);
alter table HIS_SERVICE_REQ modify (PTTT_CALENDAR_ID invisible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_STT_ID invisible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_TIME invisible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_LOGINNAME invisible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_USERNAME invisible);
alter table HIS_SERVICE_REQ modify (PLAN_TIME_FROM invisible);
alter table HIS_SERVICE_REQ modify (PLAN_TIME_TO invisible);
alter table HIS_SERVICE_REQ modify (EKIP_PLAN_ID invisible);
alter table HIS_SERVICE_REQ modify (RATION_SUM_ID invisible);
alter table HIS_SERVICE_REQ modify (RATION_TIME_ID invisible);
alter table HIS_SERVICE_REQ modify (HEALTH_EXAM_RANK_ID invisible);
alter table HIS_SERVICE_REQ modify (ATTACHMENT_FILE_URL invisible);
alter table HIS_SERVICE_REQ modify (IS_INTEGRATE_HIS_SENT invisible);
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
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_COMMUNE_CODE invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_MILITARY_RANK_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NATIONAL_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_CODE invisible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_AVATAR_URL invisible);
alter table HIS_SERVICE_REQ modify (TDL_TREATMENT_TYPE_ID invisible);
alter table HIS_SERVICE_REQ modify (NUM_ORDER visible);
alter table HIS_SERVICE_REQ modify (ESTIMATE_TIME_FROM visible);
alter table HIS_SERVICE_REQ modify (ESTIMATE_TIME_TO visible);
alter table HIS_SERVICE_REQ modify (IS_HOLD_ORDER visible);
alter table HIS_SERVICE_REQ modify (PRIORITY visible);
alter table HIS_SERVICE_REQ modify (TRACKING_ID visible);
alter table HIS_SERVICE_REQ modify (PARENT_ID visible);
alter table HIS_SERVICE_REQ modify (PREVIOUS_SERVICE_REQ_ID visible);
alter table HIS_SERVICE_REQ modify (TREATMENT_TYPE_ID visible);
alter table HIS_SERVICE_REQ modify (IS_WAIT_CHILD visible);
alter table HIS_SERVICE_REQ modify (DHST_ID visible);
alter table HIS_SERVICE_REQ modify (EXECUTE_GROUP_ID visible);
alter table HIS_SERVICE_REQ modify (ASSIGN_REASON_ID visible);
alter table HIS_SERVICE_REQ modify (IS_NOT_REQUIRE_FEE visible);
alter table HIS_SERVICE_REQ modify (IS_NO_EXECUTE visible);
alter table HIS_SERVICE_REQ modify (CALL_COUNT visible);
alter table HIS_SERVICE_REQ modify (JSON_PRINT_ID visible);
alter table HIS_SERVICE_REQ modify (JSON_FORM_ID visible);
alter table HIS_SERVICE_REQ modify (DESCRIPTION visible);
alter table HIS_SERVICE_REQ modify (SESSION_CODE visible);
alter table HIS_SERVICE_REQ modify (IS_EMERGENCY visible);
alter table HIS_SERVICE_REQ modify (IS_NOT_SHOW_MATERIAL_TRACKING visible);
alter table HIS_SERVICE_REQ modify (IS_NOT_SHOW_MEDICINE_TRACKING visible);
alter table HIS_SERVICE_REQ modify (BARCODE visible);
alter table HIS_SERVICE_REQ modify (SAMPLE_ROOM_ID visible);
alter table HIS_SERVICE_REQ modify (LIS_STT_ID visible);
alter table HIS_SERVICE_REQ modify (IS_SENT_EXT visible);
alter table HIS_SERVICE_REQ modify (IS_UPDATED_EXT visible);
alter table HIS_SERVICE_REQ modify (IS_INFORM_RESULT_BY_SMS visible);
alter table HIS_SERVICE_REQ modify (PACS_STT_ID visible);
alter table HIS_SERVICE_REQ modify (PAAN_POSITION_ID visible);
alter table HIS_SERVICE_REQ modify (PAAN_LIQUID_ID visible);
alter table HIS_SERVICE_REQ modify (LIQUID_TIME visible);
alter table HIS_SERVICE_REQ modify (ECG_BEFORE visible);
alter table HIS_SERVICE_REQ modify (ECG_AFTER visible);
alter table HIS_SERVICE_REQ modify (RESPIRATORY_BEFORE visible);
alter table HIS_SERVICE_REQ modify (RESPIRATORY_AFTER visible);
alter table HIS_SERVICE_REQ modify (SYMPTOM_BEFORE visible);
alter table HIS_SERVICE_REQ modify (SYMPTOM_AFTER visible);
alter table HIS_SERVICE_REQ modify (ADVISE visible);
alter table HIS_SERVICE_REQ modify (REHA_SUM_ID visible);
alter table HIS_SERVICE_REQ modify (PRESCRIPTION_TYPE_ID visible);
alter table HIS_SERVICE_REQ modify (USE_TIME visible);
alter table HIS_SERVICE_REQ modify (USE_TIME_TO visible);
alter table HIS_SERVICE_REQ modify (REMEDY_COUNT visible);
alter table HIS_SERVICE_REQ modify (IS_MAIN_EXAM visible);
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
alter table HIS_SERVICE_REQ modify (PART_EXAM_EAR visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NOSE visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_THROAT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_STOMATOLOGY visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE_TENSION_LEFT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYE_TENSION_RIGHT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_LEFT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_RIGHT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_GLASS_LEFT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_EYESIGHT_GLASS_RIGHT visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OEND visible);
alter table HIS_SERVICE_REQ modify (SICK_DAY visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MENTAL visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_OBSTETRIC visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_NUTRITION visible);
alter table HIS_SERVICE_REQ modify (PART_EXAM_MOTION visible);
alter table HIS_SERVICE_REQ modify (NEXT_TREAT_INTR_CODE visible);
alter table HIS_SERVICE_REQ modify (NEXT_TREATMENT_INSTRUCTION visible);
alter table HIS_SERVICE_REQ modify (SUBCLINICAL visible);
alter table HIS_SERVICE_REQ modify (TREATMENT_INSTRUCTION visible);
alter table HIS_SERVICE_REQ modify (NOTE visible);
alter table HIS_SERVICE_REQ modify (PTTT_CALENDAR_ID visible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_STT_ID visible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_TIME visible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_LOGINNAME visible);
alter table HIS_SERVICE_REQ modify (PTTT_APPROVAL_USERNAME visible);
alter table HIS_SERVICE_REQ modify (PLAN_TIME_FROM visible);
alter table HIS_SERVICE_REQ modify (PLAN_TIME_TO visible);
alter table HIS_SERVICE_REQ modify (EKIP_PLAN_ID visible);
alter table HIS_SERVICE_REQ modify (RATION_SUM_ID visible);
alter table HIS_SERVICE_REQ modify (RATION_TIME_ID visible);
alter table HIS_SERVICE_REQ modify (HEALTH_EXAM_RANK_ID visible);
alter table HIS_SERVICE_REQ modify (ATTACHMENT_FILE_URL visible);
alter table HIS_SERVICE_REQ modify (IS_INTEGRATE_HIS_SENT visible);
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
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_COMMUNE_CODE visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_MILITARY_RANK_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NATIONAL_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_CODE visible);
alter table HIS_SERVICE_REQ modify (TDL_HEIN_MEDI_ORG_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_AVATAR_URL visible);
alter table HIS_SERVICE_REQ modify (TDL_TREATMENT_TYPE_ID visible);

CREATE OR REPLACE VIEW V_HIS_SERVICE_REQ
AS SELECT SERE.*,
SERE.TDL_TREATMENT_CODE AS TREATMENT_CODE,
SRTY.SERVICE_REQ_TYPE_CODE,SRTY.SERVICE_REQ_TYPE_NAME,
SRST.SERVICE_REQ_STT_CODE,SRST.SERVICE_REQ_STT_NAME,
EROOM.ROOM_CODE AS EXECUTE_ROOM_CODE,EROOM.ROOM_NAME AS EXECUTE_ROOM_NAME,EROOM.ADDRESS AS EXECUTE_ROOM_ADDRESS,
RROOM.ROOM_CODE AS REQUEST_ROOM_CODE,RROOM.ROOM_NAME AS REQUEST_ROOM_NAME,RROOM.ROOM_TYPE_CODE AS REQUEST_ROOM_TYPE_CODE,RROOM.ROOM_TYPE_NAME AS REQUEST_ROOM_TYPE_NAME,RROOM.ADDRESS AS REQUEST_ROOM_ADDRESS,
EDEPA.DEPARTMENT_CODE AS EXECUTE_DEPARTMENT_CODE,EDEPA.DEPARTMENT_NAME AS EXECUTE_DEPARTMENT_NAME,EDEPA.BHYT_CODE AS EXECUTE_BHYT_CODE,
RDEPA.DEPARTMENT_CODE AS REQUEST_DEPARTMENT_CODE,RDEPA.DEPARTMENT_NAME AS REQUEST_DEPARTMENT_NAME,RDEPA.BHYT_CODE AS REQUEST_BHYT_CODE,
ASRE.ASSIGN_REASON_CODE,ASRE.ASSIGN_REASON_NAME
FROM HIS_SERVICE_REQ SERE
JOIN HIS_SERVICE_REQ_TYPE SRTY ON SERE.SERVICE_REQ_TYPE_ID = SRTY.ID
JOIN HIS_SERVICE_REQ_STT SRST ON SERE.SERVICE_REQ_STT_ID = SRST.ID
JOIN V_HIS_ROOM EROOM ON SERE.EXECUTE_ROOM_ID = EROOM.ID
JOIN V_HIS_ROOM RROOM ON SERE.REQUEST_ROOM_ID = RROOM.ID
JOIN HIS_DEPARTMENT EDEPA ON SERE.EXECUTE_DEPARTMENT_ID = EDEPA.ID
JOIN HIS_DEPARTMENT RDEPA ON SERE.REQUEST_DEPARTMENT_ID = RDEPA.ID
LEFT JOIN HIS_ASSIGN_REASON ASRE ON SERE.ASSIGN_REASON_ID = ASRE.ID;

ALTER VIEW V_HIS_SERVICE_REQ
ADD CONSTRAINT V_HIS_SERVICE_REQ_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_SERVICE_REQ_1
AS SELECT SERE.*,
SRST.SERVICE_REQ_STT_CODE,SRST.SERVICE_REQ_STT_NAME,
ROOM.ROOM_CODE AS EXECUTE_ROOM_CODE,ROOM.ROOM_NAME AS EXECUTE_ROOM_NAME,ROOM.ADDRESS AS EXECUTE_ROOM_ADDRESS
FROM HIS_SERVICE_REQ SERE
JOIN HIS_SERVICE_REQ_STT SRST ON SERE.SERVICE_REQ_STT_ID = SRST.ID
JOIN V_HIS_ROOM ROOM ON ROOM.ID = SERE.EXECUTE_ROOM_ID;

ALTER VIEW V_HIS_SERVICE_REQ_1
ADD CONSTRAINT V_HIS_SERVICE_REQ_1_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_SERVICE_REQ_2
AS SELECT SERE.*,
SRTY.SERVICE_REQ_TYPE_CODE,SRTY.SERVICE_REQ_TYPE_NAME,
SRST.SERVICE_REQ_STT_CODE,SRST.SERVICE_REQ_STT_NAME,
RERO.ROOM_CODE AS REQUEST_ROOM_CODE,RERO.ROOM_NAME AS REQUEST_ROOM_NAME,RERO.ADDRESS AS REQUEST_ROOM_ADDRESS,
REDE.DEPARTMENT_CODE AS REQUEST_DEPARTMENT_CODE,RERO.DEPARTMENT_NAME AS REQUEST_DEPARTMENT_NAME,
EXRO.ROOM_CODE AS EXECUTE_ROOM_CODE,EXRO.ROOM_NAME AS EXECUTE_ROOM_NAME,EXRO.ADDRESS AS EXECUTE_ROOM_ADDRESS,
EXDE.DEPARTMENT_CODE AS EXECUTE_DEPARTMENT_CODE,EXDE.DEPARTMENT_NAME AS EXECUTE_DEPARTMENT_NAME
FROM HIS_SERVICE_REQ SERE
JOIN HIS_SERVICE_REQ_TYPE SRTY ON SERE.SERVICE_REQ_TYPE_ID = SRTY.ID
JOIN HIS_SERVICE_REQ_STT SRST ON SERE.SERVICE_REQ_STT_ID = SRST.ID
JOIN V_HIS_ROOM RERO ON SERE.REQUEST_ROOM_ID = RERO.ID
JOIN HIS_DEPARTMENT REDE ON SERE.REQUEST_DEPARTMENT_ID = REDE.ID
JOIN V_HIS_ROOM EXRO ON SERE.EXECUTE_ROOM_ID = EXRO.ID
JOIN HIS_DEPARTMENT EXDE ON SERE.EXECUTE_DEPARTMENT_ID = EXDE.ID;

ALTER VIEW V_HIS_SERVICE_REQ_2
ADD CONSTRAINT V_HIS_SERVICE_REQ_2_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_SERVICE_REQ_3
AS SELECT SERE.*,
SRST.SERVICE_REQ_STT_CODE,SRST.SERVICE_REQ_STT_NAME
FROM HIS_SERVICE_REQ SERE
JOIN HIS_SERVICE_REQ_STT SRST ON SERE.SERVICE_REQ_STT_ID = SRST.ID;

ALTER VIEW V_HIS_SERVICE_REQ_3
ADD CONSTRAINT V_HIS_SERVICE_REQ_3_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_SERVICE_REQ_5
AS SELECT SERE.*,
TREA.ICD_NAME AS TREATMENT_ICD_NAME,TREA.ICD_SUB_CODE AS TREATMENT_ICD_SUB_CODE,TREA.ICD_TEXT AS TREATMENT_ICD_TEXT,
DHST.PULSE,DHST.TEMPERATURE,DHST.BLOOD_PRESSURE_MAX,DHST.BREATH_RATE,DHST.WEIGHT,DHST.HEIGHT,DHST.BLOOD_PRESSURE_MIN,DHST.CHEST,DHST.VIR_BMI,DHST.VIR_BODY_SURFACE_AREA,DHST.BELLY
FROM HIS_SERVICE_REQ SERE
JOIN HIS_TREATMENT TREA ON SERE.TREATMENT_ID = TREA.ID
LEFT JOIN HIS_DHST DHST ON SERE.DHST_ID = DHST.ID;

ALTER VIEW V_HIS_SERVICE_REQ_5
ADD CONSTRAINT V_HIS_SERVICE_REQ_5_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_SERVICE_REQ_6
AS SELECT SERE.*,
SRTY.SERVICE_REQ_TYPE_CODE,SRTY.SERVICE_REQ_TYPE_NAME,
SRST.SERVICE_REQ_STT_CODE,SRST.SERVICE_REQ_STT_NAME
FROM HIS_SERVICE_REQ SERE
JOIN HIS_SERVICE_REQ_TYPE SRTY ON SERE.SERVICE_REQ_TYPE_ID = SRTY.ID
JOIN HIS_SERVICE_REQ_STT SRST ON SERE.SERVICE_REQ_STT_ID = SRST.ID;

ALTER VIEW V_HIS_SERVICE_REQ_6
ADD CONSTRAINT V_HIS_SERVICE_REQ_6_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_SERVICE_REQ_7
AS SELECT SERE.*,
EXME.ID AS EXP_MEST_ID,EXME.EXP_MEST_CODE,EXME.EXP_MEST_TYPE_ID,EXME.MEDI_STOCK_ID,EXME.EXP_MEST_STT_ID
FROM HIS_SERVICE_REQ SERE
LEFT JOIN HIS_EXP_MEST EXME ON SERE.ID = EXME.SERVICE_REQ_ID
WHERE SERE.SERVICE_REQ_TYPE_ID IN (6,14,15,16);

ALTER VIEW V_HIS_SERVICE_REQ_7
ADD CONSTRAINT V_HIS_SERVICE_REQ_7_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT
AS SELECT TREA.*,
TRST.TREATMENT_STT_CODE,TRST.TREATMENT_STT_NAME,
TRRE.TREATMENT_RESULT_CODE,TRRE.TREATMENT_RESULT_NAME,
TETY.TREATMENT_END_TYPE_CODE,TETY.TREATMENT_END_TYPE_NAME,
ROOM.ROOM_CODE AS END_ROOM_CODE,ROOM.ROOM_NAME AS END_ROOM_NAME,
DEPA.DEPARTMENT_CODE AS END_DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME AS END_DEPARTMENT_NAME,
OWTY.OWE_TYPE_CODE,OWTY.OWE_TYPE_NAME,
DSE.DATA_STORE_CODE,DSE.DATA_STORE_NAME
FROM HIS_TREATMENT TREA
LEFT JOIN HIS_TREATMENT_STT TRST ON TREA.TREATMENT_STT_ID = TRST.ID
LEFT JOIN HIS_DATA_STORE DSE ON DSE.ID = TREA.DATA_STORE_ID
LEFT JOIN HIS_TREATMENT_RESULT TRRE ON TREA.TREATMENT_RESULT_ID = TRRE.ID
LEFT JOIN HIS_TREATMENT_END_TYPE TETY ON TREA.TREATMENT_END_TYPE_ID = TETY.ID
LEFT JOIN V_HIS_ROOM ROOM ON TREA.END_ROOM_ID = ROOM.ID
LEFT JOIN HIS_DEPARTMENT DEPA ON TREA.END_DEPARTMENT_ID = DEPA.ID
LEFT JOIN HIS_OWE_TYPE OWTY ON TREA.OWE_TYPE_ID = OWTY.ID;

ALTER VIEW V_HIS_TREATMENT
ADD CONSTRAINT V_HIS_TREATMENT_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_FEE
AS SELECT TREA.*,
(
SELECT NVL(SUM(TRAN.AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.TRANSACTION_TYPE_ID = 3 --BILL
) AS TOTAL_BILL_AMOUNT,
(
SELECT NVL(SUM(TRAN.KC_AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.KC_AMOUNT IS NOT NULL AND TRAN.TRANSACTION_TYPE_ID = 3 --BILL
) AS TOTAL_BILL_TRANSFER_AMOUNT,
(
SELECT NVL(SUM(TRAN.EXEMPTION),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.EXEMPTION IS NOT NULL AND TRAN.TRANSACTION_TYPE_ID = 3 --BILL
) AS TOTAL_BILL_EXEMPTION,
(
SELECT NVL(SUM(TRAN.TDL_BILL_FUND_AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.TRANSACTION_TYPE_ID = 3 --BILL
) AS TOTAL_BILL_FUND,
(
SELECT NVL(SUM(TRAN.AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.IS_ACTIVE = 1 AND TRAN.TRANSACTION_TYPE_ID = 1 --DEPOSIT
) AS TOTAL_DEPOSIT_AMOUNT,
(
SELECT NVL(SUM(TRAN.AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.TRANSACTION_TYPE_ID = 2 --REPAY
) AS TOTAL_REPAY_AMOUNT,
(
SELECT NVL(SUM(SESE.VIR_TOTAL_PRICE),0)
FROM HIS_SERE_SERV SESE
WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.SERVICE_REQ_ID IS NOT NULL AND (SESE.IS_DELETE IS NULL OR SESE.IS_DELETE <> 1))
) AS TOTAL_PRICE,
(
SELECT NVL(SUM(SESE.VIR_TOTAL_HEIN_PRICE),0)
FROM HIS_SERE_SERV SESE
WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.SERVICE_REQ_ID IS NOT NULL AND (SESE.IS_DELETE IS NULL OR SESE.IS_DELETE <> 1))
) AS TOTAL_HEIN_PRICE,
(
SELECT NVL(SUM(SESE.VIR_TOTAL_PATIENT_PRICE),0)
FROM HIS_SERE_SERV SESE
WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.SERVICE_REQ_ID IS NOT NULL AND (SESE.IS_DELETE IS NULL OR SESE.IS_DELETE <> 1))
) AS TOTAL_PATIENT_PRICE,
(
SELECT NVL(SUM(SESE.DISCOUNT),0)
FROM HIS_SERE_SERV SESE
WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.SERVICE_REQ_ID IS NOT NULL AND (SESE.IS_DELETE IS NULL OR SESE.IS_DELETE <> 1))
) AS TOTAL_DISCOUNT
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_FEE
ADD CONSTRAINT V_HIS_TREATMENT_FEE_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_FEE_1
AS SELECT TREA.*,
(
SELECT NVL(SUM(TRAN.AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.TRANSACTION_TYPE_ID = 3 --BILL
) AS TOTAL_BILL_AMOUNT,
(
SELECT NVL(SUM(TRAN.KC_AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.KC_AMOUNT IS NOT NULL AND TRAN.TRANSACTION_TYPE_ID = 3 --BILL
) AS TOTAL_BILL_TRANSFER_AMOUNT,
(
SELECT NVL(SUM(TRAN.AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.IS_ACTIVE = 1 AND TRAN.TRANSACTION_TYPE_ID = 1 --DEPOSIT
) AS TOTAL_DEPOSIT_AMOUNT,
(
SELECT NVL(SUM(TRAN.AMOUNT),0)
FROM HIS_TRANSACTION TRAN
WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.TRANSACTION_TYPE_ID = 2 --REPAY
) AS TOTAL_REPAY_AMOUNT,
(
SELECT NVL(SUM(SESE.VIR_TOTAL_PATIENT_PRICE),0)
FROM HIS_SERE_SERV SESE
WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.SERVICE_REQ_ID IS NOT NULL AND (SESE.IS_DELETE IS NULL OR SESE.IS_DELETE <> 1))
) AS TOTAL_PATIENT_PRICE
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_FEE_1
ADD CONSTRAINT V_HIS_TREATMENT_FEE_1_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_FEE_2
AS SELECT TREA.*,
FUND.FUND_CODE,FUND.FUND_NAME
FROM V_HIS_TREATMENT_FEE TREA
LEFT JOIN HIS_FUND FUND ON TREA.FUND_ID = FUND.ID;

ALTER VIEW V_HIS_TREATMENT_FEE_2
ADD CONSTRAINT V_HIS_TREATMENT_FEE_2_ PRIMARY KEY 
(
  ID 
)
DISABLE;


CREATE OR REPLACE VIEW V_HIS_TREATMENT_1
AS SELECT TREA.*,
(SELECT COUNT(1) FROM HIS_PATIENT_TYPE_ALTER B WHERE B.TREATMENT_ID = TREA.ID AND B.HEIN_CARD_NUMBER IS NOT NULL) AS COUNT_PATY_ALTER_BHYT,
(SELECT COUNT(1) FROM HIS_HEIN_APPROVAL WHERE TREATMENT_ID = TREA.ID AND (IS_DELETE IS NULL OR IS_DELETE <> 1)) AS COUNT_HEIN_APPROVAL,
(SELECT COUNT(1) FROM HIS_HEIN_APPROVAL WHERE TREATMENT_ID = TREA.ID AND (IS_DELETE IS NULL OR IS_DELETE <> 1) AND XML_URL IS NULL) AS COUNT_XML_URL_NULL
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_1
ADD CONSTRAINT V_HIS_TREATMENT_1_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_2
AS SELECT TRFE.*,
(SELECT C.PATIENT_TYPE_NAME || '___' || A.HEIN_CARD_NUMBER || '_' || A.HEIN_CARD_FROM_TIME || '_' || A.HEIN_CARD_TO_TIME || '_' || A.HNCODE
FROM HIS_PATIENT_TYPE_ALTER A 
JOIN HIS_PATIENT_TYPE C ON A.PATIENT_TYPE_ID = C.ID
WHERE A.TREATMENT_ID = TRFE.ID 
ORDER BY A.LOG_TIME DESC, A.ID DESC FETCH FIRST ROWS ONLY) AS PATIENT_TYPE_INFO
FROM V_HIS_TREATMENT_FEE TRFE;

ALTER VIEW V_HIS_TREATMENT_2
ADD CONSTRAINT V_HIS_TREATMENT_2_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_3
AS SELECT TREA.*,
DEPA.DEPARTMENT_CODE AS END_DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME AS END_DEPARTMENT_NAME,DEPA.BHYT_CODE AS END_BHYT_CODE,
(SELECT ACCIDENT_HURT_TYPE_ID FROM HIS_ACCIDENT_HURT WHERE TREATMENT_ID = TREA.ID ORDER BY CREATE_TIME FETCH FIRST ROW ONLY) AS ACCIDENT_HURT_TYPE_ID,
(SELECT B.BHYT_CODE FROM HIS_ACCIDENT_HURT A JOIN HIS_ACCIDENT_HURT_TYPE B ON A.ACCIDENT_HURT_TYPE_ID = B.ID WHERE A.TREATMENT_ID = TREA.ID ORDER BY A.CREATE_TIME FETCH FIRST ROW ONLY) AS ACCIDENT_HURT_TYPE_BHYT_CODE
FROM HIS_TREATMENT TREA
LEFT JOIN HIS_DEPARTMENT DEPA ON TREA.END_DEPARTMENT_ID = DEPA.ID;

ALTER VIEW V_HIS_TREATMENT_3
ADD CONSTRAINT V_HIS_TREATMENT_3_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_4
AS SELECT TREA.*,
TRET.TREATMENT_END_TYPE_NAME,
TTE.TREATMENT_TYPE_NAME,
TRT.TREATMENT_RESULT_NAME,
KCT.KSK_CONTRACT_CODE,KCT.EFFECT_DATE,KCT.EXPIRY_DATE,KCT.CONTRACT_DATE,
(SELECT LISTAGG(A.DEPARTMENT_ID, ',') WITHIN GROUP (ORDER BY A.DEPARTMENT_IN_TIME, A.ID)
FROM HIS_DEPARTMENT_TRAN A WHERE A.DEPARTMENT_IN_TIME IS NOT NULL AND A.TREATMENT_ID = TREA.ID)
AS DEPARTMENT_IDS,
(SELECT LISTAGG(A.DEPARTMENT_ID, ',') WITHIN GROUP (ORDER BY A.START_TIME, A.ID)
FROM HIS_CO_TREATMENT A WHERE A.START_TIME IS NOT NULL AND A.TDL_TREATMENT_ID = TREA.ID)
AS CO_DEPARTMENT_IDS
FROM HIS_TREATMENT TREA
LEFT JOIN HIS_TREATMENT_END_TYPE TRET ON TREA.TREATMENT_END_TYPE_ID = TRET.ID
LEFT JOIN HIS_TREATMENT_TYPE TTE ON TTE.ID = TREA.TDL_TREATMENT_TYPE_ID
LEFT JOIN HIS_TREATMENT_RESULT TRT ON TRT.ID = TREA.TREATMENT_RESULT_ID
LEFT JOIN HIS_KSK_CONTRACT KCT ON KCT.ID = TREA.TDL_KSK_CONTRACT_ID;

ALTER VIEW V_HIS_TREATMENT_4
ADD CONSTRAINT V_HIS_TREATMENT_4_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_6
AS SELECT TRFE.*,
(TOTAL_PATIENT_PRICE - (TOTAL_DEPOSIT_AMOUNT + TOTAL_BILL_AMOUNT - TOTAL_BILL_TRANSFER_AMOUNT 
- TOTAL_BILL_FUND - TOTAL_REPAY_AMOUNT - TOTAL_BILL_EXEMPTION) - TOTAL_BILL_FUND - TOTAL_BILL_EXEMPTION) AS REMAIN_AMOUNT,
(SELECT A.DEPARTMENT_ID FROM HIS_DEPARTMENT_TRAN A 
WHERE A.TREATMENT_ID = TRFE.ID AND A.DEPARTMENT_IN_TIME IS NOT NULL 
ORDER BY A.DEPARTMENT_IN_TIME DESC FETCH FIRST ROW ONLY) AS DEPARTMENT_ID
FROM V_HIS_TREATMENT_FEE TRFE
WHERE TRFE.CLINICAL_IN_TIME IS NOT NULL;

ALTER VIEW V_HIS_TREATMENT_6
ADD CONSTRAINT V_HIS_TREATMENT_6_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_7
AS SELECT TREA.*,
(SELECT C.PATIENT_TYPE_CODE || '_' || A.HEIN_MEDI_ORG_CODE || '_' || A.RIGHT_ROUTE_TYPE_CODE
FROM HIS_PATIENT_TYPE_ALTER A
JOIN HIS_PATIENT_TYPE C ON A.PATIENT_TYPE_ID = C.ID
WHERE A.TREATMENT_ID = TREA.ID AND A.LOG_TIME <= TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')
ORDER BY A.LOG_TIME DESC, A.ID DESC FETCH FIRST ROWS ONLY) AS PATIENT_TYPE
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_7
ADD CONSTRAINT V_HIS_TREATMENT_7_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_8
AS SELECT TREA.*,
(SELECT C.PATIENT_TYPE_NAME || '___' || A.HEIN_CARD_NUMBER || '_' || A.HEIN_CARD_FROM_TIME || '_' || A.HEIN_CARD_TO_TIME || '_' || A.HNCODE
FROM HIS_PATIENT_TYPE_ALTER A 
JOIN HIS_PATIENT_TYPE C ON A.PATIENT_TYPE_ID = C.ID
WHERE A.TREATMENT_ID = TREA.ID
ORDER BY A.LOG_TIME DESC, A.ID DESC FETCH FIRST ROWS ONLY) AS PATIENT_TYPE_INFO
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_8
ADD CONSTRAINT V_HIS_TREATMENT_8_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_9
AS SELECT TREA.*,
TRST.TREATMENT_STT_CODE,TRST.TREATMENT_STT_NAME,
TRRE.TREATMENT_RESULT_CODE,TRRE.TREATMENT_RESULT_NAME,
TETY.TREATMENT_END_TYPE_CODE,TETY.TREATMENT_END_TYPE_NAME,
ROOM.ROOM_CODE AS END_ROOM_CODE,ROOM.ROOM_NAME AS END_ROOM_NAME,
DEPA.DEPARTMENT_CODE AS END_DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME AS END_DEPARTMENT_NAME,
DSE.DATA_STORE_CODE,DSE.DATA_STORE_NAME,
(SELECT A.TREATMENT_TYPE_ID FROM HIS_PATIENT_TYPE_ALTER A WHERE A.TREATMENT_ID = TREA.ID ORDER BY A.LOG_TIME DESC, A.ID DESC FETCH FIRST ROWS ONLY) AS TREATMENT_TYPE_ID,
(SELECT A.GIVE_DATE FROM HIS_TREATMENT_BORROW A WHERE A.TREATMENT_ID = TREA.ID AND RECEIVE_TIME IS NULL ORDER BY ID DESC FETCH FIRST ROW ONLY) AS GIVE_DATE,
(SELECT A.APPOINTMENT_TIME FROM HIS_TREATMENT_BORROW A WHERE A.TREATMENT_ID = TREA.ID AND RECEIVE_TIME IS NULL ORDER BY ID DESC FETCH FIRST ROW ONLY) AS BORROW_APPOINTMENT_TIME
FROM HIS_TREATMENT TREA
LEFT JOIN HIS_TREATMENT_STT TRST ON TREA.TREATMENT_STT_ID = TRST.ID
LEFT JOIN HIS_DATA_STORE DSE ON DSE.ID = TREA.DATA_STORE_ID
LEFT JOIN HIS_TREATMENT_RESULT TRRE ON TREA.TREATMENT_RESULT_ID = TRRE.ID
LEFT JOIN HIS_TREATMENT_END_TYPE TETY ON TREA.TREATMENT_END_TYPE_ID = TETY.ID
LEFT JOIN V_HIS_ROOM ROOM ON TREA.END_ROOM_ID = ROOM.ID
LEFT JOIN HIS_DEPARTMENT DEPA ON TREA.END_DEPARTMENT_ID = DEPA.ID;

ALTER VIEW V_HIS_TREATMENT_9
ADD CONSTRAINT V_HIS_TREATMENT_9_ PRIMARY KEY 
(
  ID 
)
DISABLE;
