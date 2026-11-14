alter table HIS_HEIN_APPROVAL modify (PATIENT_TYPE_ID invisible);
alter table HIS_HEIN_APPROVAL modify (EXECUTE_LOGINNAME invisible);
alter table HIS_HEIN_APPROVAL modify (EXECUTE_USERNAME invisible);
alter table HIS_HEIN_APPROVAL modify (EXECUTE_TIME invisible);
alter table HIS_HEIN_APPROVAL modify (TREATMENT_TYPE_ID invisible);
alter table HIS_HEIN_APPROVAL modify (XML_URL invisible);
alter table HIS_HEIN_APPROVAL modify (LEVEL_CODE invisible);
alter table HIS_HEIN_APPROVAL modify (RIGHT_ROUTE_CODE invisible);
alter table HIS_HEIN_APPROVAL modify (RIGHT_ROUTE_TYPE_CODE invisible);
alter table HIS_HEIN_APPROVAL modify (LIVE_AREA_CODE invisible);
alter table HIS_HEIN_APPROVAL modify (HEIN_MEDI_ORG_CODE invisible);
alter table HIS_HEIN_APPROVAL modify (HEIN_MEDI_ORG_NAME invisible);
alter table HIS_HEIN_APPROVAL modify (HAS_BIRTH_CERTIFICATE invisible);
alter table HIS_HEIN_APPROVAL modify (HEIN_CARD_NUMBER invisible);
alter table HIS_HEIN_APPROVAL modify (HEIN_CARD_FROM_TIME invisible);
alter table HIS_HEIN_APPROVAL modify (HEIN_CARD_TO_TIME invisible);
alter table HIS_HEIN_APPROVAL modify (ADDRESS invisible);
alter table HIS_HEIN_APPROVAL modify (CASHIER_ROOM_ID invisible);
alter table HIS_HEIN_APPROVAL modify (JOIN_5_YEAR invisible);
alter table HIS_HEIN_APPROVAL modify (PAID_6_MONTH invisible);
alter table HIS_HEIN_APPROVAL modify (FREE_CO_PAID_TIME invisible);

alter table HIS_HEIN_APPROVAL modify (TREATMENT_TYPE_ID visible);
alter table HIS_HEIN_APPROVAL modify (CASHIER_ROOM_ID visible);
alter table HIS_HEIN_APPROVAL modify (EXECUTE_LOGINNAME visible);
alter table HIS_HEIN_APPROVAL modify (EXECUTE_USERNAME visible);
alter table HIS_HEIN_APPROVAL modify (EXECUTE_TIME visible);
alter table HIS_HEIN_APPROVAL modify (XML_URL visible);
alter table HIS_HEIN_APPROVAL modify (LEVEL_CODE visible);
alter table HIS_HEIN_APPROVAL modify (RIGHT_ROUTE_CODE visible);
alter table HIS_HEIN_APPROVAL modify (RIGHT_ROUTE_TYPE_CODE visible);
alter table HIS_HEIN_APPROVAL modify (LIVE_AREA_CODE visible);
alter table HIS_HEIN_APPROVAL modify (HEIN_MEDI_ORG_CODE visible);
alter table HIS_HEIN_APPROVAL modify (HEIN_MEDI_ORG_NAME visible);
alter table HIS_HEIN_APPROVAL modify (HAS_BIRTH_CERTIFICATE visible);
alter table HIS_HEIN_APPROVAL modify (HEIN_CARD_NUMBER visible);
alter table HIS_HEIN_APPROVAL modify (HEIN_CARD_FROM_TIME visible);
alter table HIS_HEIN_APPROVAL modify (HEIN_CARD_TO_TIME visible);
alter table HIS_HEIN_APPROVAL modify (ADDRESS visible);
alter table HIS_HEIN_APPROVAL modify (JOIN_5_YEAR visible);
alter table HIS_HEIN_APPROVAL modify (PAID_6_MONTH visible);
alter table HIS_HEIN_APPROVAL modify (FREE_CO_PAID_TIME visible);
alter table HIS_HEIN_APPROVAL modify (PATIENT_TYPE_ID visible);

ALTER TABLE HIS_HEIN_APPROVAL 
DROP CONSTRAINT HIS_HEIN_APPROVAL_FK1;

ALTER TABLE HIS_HEIN_APPROVAL 
DROP COLUMN PATIENT_TYPE_ID;

CREATE OR REPLACE VIEW V_HIS_HEIN_APPROVAL
AS SELECT /*+ PARALLEL(5) */ HEAP.*,
TRTY.TREATMENT_TYPE_CODE,TRTY.TREATMENT_TYPE_NAME,TRTY.HEIN_TREATMENT_TYPE_CODE,
TREA.BRANCH_ID,TREA.TREATMENT_CODE,TREA.PATIENT_ID,TREA.TDL_PATIENT_CODE,TREA.TDL_PATIENT_FIRST_NAME,TREA.TDL_PATIENT_LAST_NAME,TREA.VIR_PATIENT_NAME,TREA.TDL_PATIENT_DOB,TREA.TDL_PATIENT_ADDRESS,TREA.TDL_PATIENT_HAS_NOT_DAY_DOB,TREA.TDL_PATIENT_GENDER_NAME,TREA.TDL_PATIENT_GENDER_ID,
CARO.CASHIER_ROOM_CODE,CARO.CASHIER_ROOM_NAME,CARO.ROOM_ID,
ROOM.DEPARTMENT_ID,
DEPA.DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME
FROM HIS_HEIN_APPROVAL HEAP
JOIN HIS_TREATMENT TREA ON HEAP.TREATMENT_ID = TREA.ID
JOIN HIS_TREATMENT_TYPE TRTY ON HEAP.TREATMENT_TYPE_ID = TRTY.ID
JOIN HIS_CASHIER_ROOM CARO ON HEAP.CASHIER_ROOM_ID = CARO.ID
JOIN HIS_ROOM ROOM ON CARO.ROOM_ID = ROOM.ID
JOIN HIS_DEPARTMENT DEPA ON ROOM.DEPARTMENT_ID = DEPA.ID;

ALTER VIEW V_HIS_HEIN_APPROVAL
ADD CONSTRAINT V_HIS_HEIN_APPROVAL_ PRIMARY KEY 
(
  ID 
)
DISABLE;

alter table HIS_BLOOD modify (BLOOD_CODE invisible);
alter table HIS_BLOOD modify (BLOOD_TYPE_ID invisible);
alter table HIS_BLOOD modify (IMP_PRICE invisible);
alter table HIS_BLOOD modify (IMP_VAT_RATIO invisible);
alter table HIS_BLOOD modify (INTERNAL_PRICE invisible);
alter table HIS_BLOOD modify (IMP_TIME invisible);
alter table HIS_BLOOD modify (PACKAGE_NUMBER invisible);
alter table HIS_BLOOD modify (EXPIRED_DATE invisible);
alter table HIS_BLOOD modify (BID_NUM_ORDER invisible);
alter table HIS_BLOOD modify (BID_ID invisible);
alter table HIS_BLOOD modify (MEDI_STOCK_ID invisible);
alter table HIS_BLOOD modify (MEDI_PART_ID invisible);
alter table HIS_BLOOD modify (SUPPLIER_ID invisible);
alter table HIS_BLOOD modify (IMP_SOURCE_ID invisible);
alter table HIS_BLOOD modify (IS_INFECT invisible);
alter table HIS_BLOOD modify (BLOOD_ABO_ID invisible);
alter table HIS_BLOOD modify (BLOOD_RH_ID invisible);
alter table HIS_BLOOD modify (PACKING_TIME invisible);
alter table HIS_BLOOD modify (GIVE_NAME invisible);
alter table HIS_BLOOD modify (GIVE_CODE invisible);
alter table HIS_BLOOD modify (BLOOD_CODE visible);
alter table HIS_BLOOD modify (BLOOD_TYPE_ID visible);
alter table HIS_BLOOD modify (BLOOD_ABO_ID visible);
alter table HIS_BLOOD modify (BLOOD_RH_ID visible);
alter table HIS_BLOOD modify (MEDI_STOCK_ID visible);
alter table HIS_BLOOD modify (MEDI_PART_ID visible);
alter table HIS_BLOOD modify (SUPPLIER_ID visible);
alter table HIS_BLOOD modify (IMP_SOURCE_ID visible);
alter table HIS_BLOOD modify (BID_ID visible);
alter table HIS_BLOOD modify (BID_NUM_ORDER visible);
alter table HIS_BLOOD modify (IMP_PRICE visible);
alter table HIS_BLOOD modify (IMP_VAT_RATIO visible);
alter table HIS_BLOOD modify (INTERNAL_PRICE visible);
alter table HIS_BLOOD modify (IMP_TIME visible);
alter table HIS_BLOOD modify (PACKING_TIME visible);
alter table HIS_BLOOD modify (PACKAGE_NUMBER visible);
alter table HIS_BLOOD modify (EXPIRED_DATE visible);
alter table HIS_BLOOD modify (IS_INFECT visible);
alter table HIS_BLOOD modify (GIVE_NAME visible);
alter table HIS_BLOOD modify (GIVE_CODE visible);

alter table HIS_BLOOD_TYPE modify (IMP_PRICE invisible);
alter table HIS_BLOOD_TYPE modify (IMP_VAT_RATIO invisible);
alter table HIS_BLOOD_TYPE modify (PACKING_TYPE_ID invisible);
alter table HIS_BLOOD_TYPE modify (INTERNAL_PRICE invisible);
alter table HIS_BLOOD_TYPE modify (ALERT_EXPIRED_DATE invisible);
alter table HIS_BLOOD_TYPE modify (BLOOD_GROUP_ID invisible);
alter table HIS_BLOOD_TYPE modify (BLOOD_VOLUME_ID invisible);
alter table HIS_BLOOD_TYPE modify (ELEMENT invisible);
alter table HIS_BLOOD_TYPE modify (TDL_SERVICE_UNIT_ID invisible);
alter table HIS_BLOOD_TYPE modify (TDL_SERVICE_UNIT_ID visible);
alter table HIS_BLOOD_TYPE modify (BLOOD_VOLUME_ID visible);
alter table HIS_BLOOD_TYPE modify (BLOOD_GROUP_ID visible);
alter table HIS_BLOOD_TYPE modify (PACKING_TYPE_ID visible);
alter table HIS_BLOOD_TYPE modify (IMP_PRICE visible);
alter table HIS_BLOOD_TYPE modify (IMP_VAT_RATIO visible);
alter table HIS_BLOOD_TYPE modify (INTERNAL_PRICE visible);
alter table HIS_BLOOD_TYPE modify (ALERT_EXPIRED_DATE visible);
alter table HIS_BLOOD_TYPE modify (ELEMENT visible);

alter table HIS_CARE modify (EXECUTE_TIME invisible);
alter table HIS_CARE modify (TREATMENT_ID invisible);
alter table HIS_CARE modify (EXECUTE_LOGINNAME invisible);
alter table HIS_CARE modify (EXECUTE_USERNAME invisible);
alter table HIS_CARE modify (DHST_ID invisible);
alter table HIS_CARE modify (AWARENESS_ID invisible);
alter table HIS_CARE modify (MUCOCUTANEOUS invisible);
alter table HIS_CARE modify (URINE invisible);
alter table HIS_CARE modify (DEJECTA invisible);
alter table HIS_CARE modify (NUTRITION invisible);
alter table HIS_CARE modify (SANITARY invisible);
alter table HIS_CARE modify (TUTORIAL invisible);
alter table HIS_CARE modify (EDUCATION invisible);
alter table HIS_CARE modify (HAS_TEST invisible);
alter table HIS_CARE modify (HAS_MEDICINE invisible);
alter table HIS_CARE modify (HAS_ADD_MEDICINE invisible);
alter table HIS_CARE modify (EXECUTE_ROOM_ID invisible);
alter table HIS_CARE modify (EXECUTE_DEPARTMENT_ID invisible);
alter table HIS_CARE modify (CARE_SUM_ID invisible);
alter table HIS_CARE modify (AWARENESS invisible);
alter table HIS_CARE modify (TRACKING_ID invisible);

alter table HIS_CARE modify (TREATMENT_ID visible);
alter table HIS_CARE modify (CARE_SUM_ID visible);
alter table HIS_CARE modify (TRACKING_ID visible);
alter table HIS_CARE modify (DHST_ID visible);
alter table HIS_CARE modify (AWARENESS_ID visible);
alter table HIS_CARE modify (EXECUTE_ROOM_ID visible);
alter table HIS_CARE modify (EXECUTE_DEPARTMENT_ID visible);
alter table HIS_CARE modify (EXECUTE_TIME visible);
alter table HIS_CARE modify (EXECUTE_LOGINNAME visible);
alter table HIS_CARE modify (EXECUTE_USERNAME visible);
alter table HIS_CARE modify (MUCOCUTANEOUS visible);
alter table HIS_CARE modify (URINE visible);
alter table HIS_CARE modify (DEJECTA visible);
alter table HIS_CARE modify (NUTRITION visible);
alter table HIS_CARE modify (SANITARY visible);
alter table HIS_CARE modify (TUTORIAL visible);
alter table HIS_CARE modify (EDUCATION visible);
alter table HIS_CARE modify (AWARENESS visible);
alter table HIS_CARE modify (HAS_TEST visible);
alter table HIS_CARE modify (HAS_MEDICINE visible);
alter table HIS_CARE modify (HAS_ADD_MEDICINE visible);

alter table HIS_CARE_SUM modify (NUM_ORDER invisible);
alter table HIS_CARE_SUM modify (ICD_ID invisible);
alter table HIS_CARE_SUM modify (ICD_TEXT invisible);
alter table HIS_CARE_SUM modify (ICD_MAIN_TEXT invisible);
alter table HIS_CARE_SUM modify (ICD_SUB_CODE invisible);
alter table HIS_CARE_SUM modify (ICD_CODE invisible);

alter table HIS_CARE_SUM modify (ICD_ID visible);
alter table HIS_CARE_SUM modify (ICD_CODE visible);
alter table HIS_CARE_SUM modify (ICD_MAIN_TEXT visible);
alter table HIS_CARE_SUM modify (ICD_SUB_CODE visible);
alter table HIS_CARE_SUM modify (ICD_TEXT visible);
alter table HIS_CARE_SUM modify (NUM_ORDER visible);

alter table HIS_DEBATE modify (REQUEST_LOGINNAME invisible);
alter table HIS_DEBATE modify (REQUEST_USERNAME invisible);
alter table HIS_DEBATE modify (DEBATE_TIME invisible);
alter table HIS_DEBATE modify (LOCATION invisible);
alter table HIS_DEBATE modify (REQUEST_CONTENT invisible);
alter table HIS_DEBATE modify (PATHOLOGICAL_HISTORY invisible);
alter table HIS_DEBATE modify (HOSPITALIZATION_STATE invisible);
alter table HIS_DEBATE modify (BEFORE_DIAGNOSTIC invisible);
alter table HIS_DEBATE modify (TREATMENT_TRACKING invisible);
alter table HIS_DEBATE modify (DIAGNOSTIC invisible);
alter table HIS_DEBATE modify (TREATMENT_METHOD invisible);
alter table HIS_DEBATE modify (CARE_METHOD invisible);
alter table HIS_DEBATE modify (CONCLUSION invisible);
alter table HIS_DEBATE modify (ICD_ID invisible);
alter table HIS_DEBATE modify (DISCUSSION invisible);
alter table HIS_DEBATE modify (TREATMENT_FROM_TIME invisible);
alter table HIS_DEBATE modify (TREATMENT_TO_TIME invisible);
alter table HIS_DEBATE modify (DEPARTMENT_ID invisible);
alter table HIS_DEBATE modify (ICD_MAIN_TEXT invisible);
alter table HIS_DEBATE modify (ICD_TEXT invisible);
alter table HIS_DEBATE modify (ICD_SUB_CODE invisible);
alter table HIS_DEBATE modify (ICD_CODE invisible);

alter table HIS_DEBATE modify (ICD_ID visible);
alter table HIS_DEBATE modify (ICD_CODE visible);
alter table HIS_DEBATE modify (ICD_MAIN_TEXT visible);
alter table HIS_DEBATE modify (ICD_SUB_CODE visible);
alter table HIS_DEBATE modify (ICD_TEXT visible);
alter table HIS_DEBATE modify (DEPARTMENT_ID visible);
alter table HIS_DEBATE modify (DEBATE_TIME visible);
alter table HIS_DEBATE modify (REQUEST_LOGINNAME visible);
alter table HIS_DEBATE modify (REQUEST_USERNAME visible);
alter table HIS_DEBATE modify (TREATMENT_TRACKING visible);
alter table HIS_DEBATE modify (TREATMENT_FROM_TIME visible);
alter table HIS_DEBATE modify (TREATMENT_TO_TIME visible);
alter table HIS_DEBATE modify (TREATMENT_METHOD visible);
alter table HIS_DEBATE modify (LOCATION visible);
alter table HIS_DEBATE modify (REQUEST_CONTENT visible);
alter table HIS_DEBATE modify (PATHOLOGICAL_HISTORY visible);
alter table HIS_DEBATE modify (HOSPITALIZATION_STATE visible);
alter table HIS_DEBATE modify (BEFORE_DIAGNOSTIC visible);
alter table HIS_DEBATE modify (DIAGNOSTIC visible);
alter table HIS_DEBATE modify (CARE_METHOD visible);
alter table HIS_DEBATE modify (CONCLUSION visible);
alter table HIS_DEBATE modify (DISCUSSION visible);

alter table HIS_DHST modify (EXECUTE_TIME invisible);
alter table HIS_DHST modify (TREATMENT_ID invisible);
alter table HIS_DHST modify (TEMPERATURE invisible);
alter table HIS_DHST modify (BREATH_RATE invisible);
alter table HIS_DHST modify (WEIGHT invisible);
alter table HIS_DHST modify (HEIGHT invisible);
alter table HIS_DHST modify (EXECUTE_LOGINNAME invisible);
alter table HIS_DHST modify (EXECUTE_USERNAME invisible);
alter table HIS_DHST modify (EXECUTE_ROOM_ID invisible);
alter table HIS_DHST modify (EXECUTE_DEPARTMENT_ID invisible);
alter table HIS_DHST modify (CHEST invisible);
alter table HIS_DHST modify (VIR_BMI invisible);
alter table HIS_DHST modify (VIR_BODY_SURFACE_AREA invisible);
alter table HIS_DHST modify (DHST_SUM_ID invisible);
alter table HIS_DHST modify (TRACKING_ID invisible);
alter table HIS_DHST modify (BELLY invisible);
alter table HIS_DHST modify (BLOOD_PRESSURE_MAX invisible);
alter table HIS_DHST modify (BLOOD_PRESSURE_MIN invisible);
alter table HIS_DHST modify (PULSE invisible);
alter table HIS_DHST modify (CARE_ID invisible);
alter table HIS_DHST modify (TREATMENT_ID visible);
alter table HIS_DHST modify (DHST_SUM_ID visible);
alter table HIS_DHST modify (TRACKING_ID visible);
alter table HIS_DHST modify (CARE_ID visible);
alter table HIS_DHST modify (EXECUTE_ROOM_ID visible);
alter table HIS_DHST modify (EXECUTE_DEPARTMENT_ID visible);
alter table HIS_DHST modify (EXECUTE_LOGINNAME visible);
alter table HIS_DHST modify (EXECUTE_USERNAME visible);
alter table HIS_DHST modify (EXECUTE_TIME visible);
alter table HIS_DHST modify (TEMPERATURE visible);
alter table HIS_DHST modify (BREATH_RATE visible);
alter table HIS_DHST modify (WEIGHT visible);
alter table HIS_DHST modify (HEIGHT visible);
alter table HIS_DHST modify (CHEST visible);
alter table HIS_DHST modify (BELLY visible);
alter table HIS_DHST modify (BLOOD_PRESSURE_MAX visible);
alter table HIS_DHST modify (BLOOD_PRESSURE_MIN visible);
alter table HIS_DHST modify (PULSE visible);
alter table HIS_DHST modify (VIR_BMI visible);
alter table HIS_DHST modify (VIR_BODY_SURFACE_AREA visible);

alter table HIS_INFUSION modify (REQUEST_LOGINNAME invisible);
alter table HIS_INFUSION modify (REQUEST_USERNAME invisible);
alter table HIS_INFUSION modify (EXECUTE_LOGINNAME invisible);
alter table HIS_INFUSION modify (EXECUTE_USERNAME invisible);
alter table HIS_INFUSION modify (START_TIME invisible);
alter table HIS_INFUSION modify (FINISH_TIME invisible);
alter table HIS_INFUSION modify (SPEED invisible);
alter table HIS_INFUSION modify (INFUSION_SUM_ID invisible);
alter table HIS_INFUSION modify (MEDICINE_ID invisible);
alter table HIS_INFUSION modify (SERVICE_UNIT_ID invisible);
alter table HIS_INFUSION modify (AMOUNT invisible);

alter table HIS_INFUSION modify (INFUSION_SUM_ID visible);
alter table HIS_INFUSION modify (MEDICINE_ID visible);
alter table HIS_INFUSION modify (SERVICE_UNIT_ID visible);
alter table HIS_INFUSION modify (START_TIME visible);
alter table HIS_INFUSION modify (FINISH_TIME visible);
alter table HIS_INFUSION modify (AMOUNT visible);
alter table HIS_INFUSION modify (SPEED visible);
alter table HIS_INFUSION modify (REQUEST_LOGINNAME visible);
alter table HIS_INFUSION modify (REQUEST_USERNAME visible);
alter table HIS_INFUSION modify (EXECUTE_LOGINNAME visible);
alter table HIS_INFUSION modify (EXECUTE_USERNAME visible);

alter table HIS_INFUSION_SUM modify (ICD_ID invisible);
alter table HIS_INFUSION_SUM modify (ICD_TEXT invisible);
alter table HIS_INFUSION_SUM modify (ICD_MAIN_TEXT invisible);
alter table HIS_INFUSION_SUM modify (DEPARTMENT_ID invisible);
alter table HIS_INFUSION_SUM modify (ROOM_ID invisible);
alter table HIS_INFUSION_SUM modify (ICD_SUB_CODE invisible);
alter table HIS_INFUSION_SUM modify (ICD_CODE invisible);
alter table HIS_INFUSION_SUM modify (DEPARTMENT_ID visible);
alter table HIS_INFUSION_SUM modify (ROOM_ID visible);
alter table HIS_INFUSION_SUM modify (ICD_ID visible);
alter table HIS_INFUSION_SUM modify (ICD_CODE visible);
alter table HIS_INFUSION_SUM modify (ICD_MAIN_TEXT visible);
alter table HIS_INFUSION_SUM modify (ICD_SUB_CODE visible);
alter table HIS_INFUSION_SUM modify (ICD_TEXT visible);

alter table HIS_MATERIAL modify (AMOUNT invisible);
alter table HIS_MATERIAL modify (IMP_PRICE invisible);
alter table HIS_MATERIAL modify (IMP_VAT_RATIO invisible);
alter table HIS_MATERIAL modify (INTERNAL_PRICE invisible);
alter table HIS_MATERIAL modify (IMP_TIME invisible);
alter table HIS_MATERIAL modify (SUPPLIER_ID invisible);
alter table HIS_MATERIAL modify (PACKAGE_NUMBER invisible);
alter table HIS_MATERIAL modify (EXPIRED_DATE invisible);
alter table HIS_MATERIAL modify (BID_NUM_ORDER invisible);
alter table HIS_MATERIAL modify (BID_ID invisible);
alter table HIS_MATERIAL modify (IMP_SOURCE_ID invisible);
alter table HIS_MATERIAL modify (BID_GROUP_CODE invisible);
alter table HIS_MATERIAL modify (BID_PACKAGE_CODE invisible);

alter table HIS_MATERIAL modify (SUPPLIER_ID visible);
alter table HIS_MATERIAL modify (BID_ID visible);
alter table HIS_MATERIAL modify (BID_NUM_ORDER visible);
alter table HIS_MATERIAL modify (BID_GROUP_CODE visible);
alter table HIS_MATERIAL modify (BID_PACKAGE_CODE visible);
alter table HIS_MATERIAL modify (PACKAGE_NUMBER visible);
alter table HIS_MATERIAL modify (EXPIRED_DATE visible);
alter table HIS_MATERIAL modify (IMP_SOURCE_ID visible);
alter table HIS_MATERIAL modify (IMP_PRICE visible);
alter table HIS_MATERIAL modify (IMP_VAT_RATIO visible);
alter table HIS_MATERIAL modify (INTERNAL_PRICE visible);
alter table HIS_MATERIAL modify (IMP_TIME visible);
alter table HIS_MATERIAL modify (AMOUNT visible);

alter table HIS_MEDI_REACT modify (MEDI_REACT_TYPE_ID invisible);
alter table HIS_MEDI_REACT modify (MEDICINE_ID invisible);
alter table HIS_MEDI_REACT modify (REQUEST_LOGINNAME invisible);
alter table HIS_MEDI_REACT modify (REQUEST_USERNAME invisible);
alter table HIS_MEDI_REACT modify (EXECUTE_LOGINNAME invisible);
alter table HIS_MEDI_REACT modify (EXECUTE_USERNAME invisible);
alter table HIS_MEDI_REACT modify (EXECUTE_TIME invisible);
alter table HIS_MEDI_REACT modify (CHECK_LOGINNAME invisible);
alter table HIS_MEDI_REACT modify (CHECK_USERNAME invisible);
alter table HIS_MEDI_REACT modify (CHECK_TIME invisible);
alter table HIS_MEDI_REACT modify (CHECK_RESULT invisible);
alter table HIS_MEDI_REACT modify (MEDI_REACT_SUM_ID invisible);

alter table HIS_MEDI_REACT modify (MEDI_REACT_TYPE_ID visible);
alter table HIS_MEDI_REACT modify (MEDI_REACT_SUM_ID visible);
alter table HIS_MEDI_REACT modify (MEDICINE_ID visible);
alter table HIS_MEDI_REACT modify (REQUEST_LOGINNAME visible);
alter table HIS_MEDI_REACT modify (REQUEST_USERNAME visible);
alter table HIS_MEDI_REACT modify (EXECUTE_LOGINNAME visible);
alter table HIS_MEDI_REACT modify (EXECUTE_USERNAME visible);
alter table HIS_MEDI_REACT modify (EXECUTE_TIME visible);
alter table HIS_MEDI_REACT modify (CHECK_LOGINNAME visible);
alter table HIS_MEDI_REACT modify (CHECK_USERNAME visible);
alter table HIS_MEDI_REACT modify (CHECK_TIME visible);
alter table HIS_MEDI_REACT modify (CHECK_RESULT visible);

alter table HIS_MEDI_REACT_SUM modify (ICD_ID invisible);
alter table HIS_MEDI_REACT_SUM modify (ICD_MAIN_TEXT invisible);
alter table HIS_MEDI_REACT_SUM modify (ICD_TEXT invisible);
alter table HIS_MEDI_REACT_SUM modify (DEPARTMENT_ID invisible);
alter table HIS_MEDI_REACT_SUM modify (ROOM_ID invisible);
alter table HIS_MEDI_REACT_SUM modify (ICD_SUB_CODE invisible);
alter table HIS_MEDI_REACT_SUM modify (ICD_CODE invisible);
alter table HIS_MEDI_REACT_SUM modify (DEPARTMENT_ID visible);
alter table HIS_MEDI_REACT_SUM modify (ROOM_ID visible);
alter table HIS_MEDI_REACT_SUM modify (ICD_ID visible);
alter table HIS_MEDI_REACT_SUM modify (ICD_CODE visible);
alter table HIS_MEDI_REACT_SUM modify (ICD_MAIN_TEXT visible);
alter table HIS_MEDI_REACT_SUM modify (ICD_SUB_CODE visible);
alter table HIS_MEDI_REACT_SUM modify (ICD_TEXT visible);

alter table HIS_MEDI_STOCK modify (IS_ALLOW_IMP_SUPPLIER invisible);
alter table HIS_MEDI_STOCK modify (IS_BUSINESS invisible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_APPROVE_EXP invisible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_EXECUTE_EXP invisible);
alter table HIS_MEDI_STOCK modify (IS_CABINET invisible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_CREATE_CHMS_IMP invisible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_APPROVE_IMP invisible);
alter table HIS_MEDI_STOCK modify (IS_GOODS_RESTRICT invisible);
alter table HIS_MEDI_STOCK modify (BHYT_HEAD_CODE invisible);
alter table HIS_MEDI_STOCK modify (NOT_IN_BHYT_HEAD_CODE invisible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_EXECUTE_IMP invisible);

alter table HIS_MEDI_STOCK modify (BHYT_HEAD_CODE visible);
alter table HIS_MEDI_STOCK modify (NOT_IN_BHYT_HEAD_CODE visible);
alter table HIS_MEDI_STOCK modify (IS_ALLOW_IMP_SUPPLIER visible);
alter table HIS_MEDI_STOCK modify (IS_CABINET visible);
alter table HIS_MEDI_STOCK modify (IS_BUSINESS visible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_APPROVE_EXP visible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_EXECUTE_EXP visible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_CREATE_CHMS_IMP visible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_APPROVE_IMP visible);
alter table HIS_MEDI_STOCK modify (IS_AUTO_EXECUTE_IMP visible);
alter table HIS_MEDI_STOCK modify (IS_GOODS_RESTRICT visible);

alter table HIS_MEDICINE modify (AMOUNT invisible);
alter table HIS_MEDICINE modify (IMP_PRICE invisible);
alter table HIS_MEDICINE modify (IMP_VAT_RATIO invisible);
alter table HIS_MEDICINE modify (INTERNAL_PRICE invisible);
alter table HIS_MEDICINE modify (IMP_TIME invisible);
alter table HIS_MEDICINE modify (SUPPLIER_ID invisible);
alter table HIS_MEDICINE modify (PACKAGE_NUMBER invisible);
alter table HIS_MEDICINE modify (EXPIRED_DATE invisible);
alter table HIS_MEDICINE modify (BID_NUM_ORDER invisible);
alter table HIS_MEDICINE modify (BID_ID invisible);
alter table HIS_MEDICINE modify (MEDICINE_REGISTER_NUMBER invisible);
alter table HIS_MEDICINE modify (MEDICINE_BYT_NUM_ORDER invisible);
alter table HIS_MEDICINE modify (MEDICINE_TCY_NUM_ORDER invisible);
alter table HIS_MEDICINE modify (MEDICINE_IS_STAR_MARK invisible);
alter table HIS_MEDICINE modify (IMP_SOURCE_ID invisible);
alter table HIS_MEDICINE modify (BID_GROUP_CODE invisible);
alter table HIS_MEDICINE modify (BID_PACKAGE_CODE invisible);

alter table HIS_MEDICINE modify (SUPPLIER_ID visible);
alter table HIS_MEDICINE modify (PACKAGE_NUMBER visible);
alter table HIS_MEDICINE modify (EXPIRED_DATE visible);
alter table HIS_MEDICINE modify (AMOUNT visible);
alter table HIS_MEDICINE modify (IMP_SOURCE_ID visible);
alter table HIS_MEDICINE modify (IMP_TIME visible);
alter table HIS_MEDICINE modify (IMP_PRICE visible);
alter table HIS_MEDICINE modify (IMP_VAT_RATIO visible);
alter table HIS_MEDICINE modify (INTERNAL_PRICE visible);
alter table HIS_MEDICINE modify (BID_ID visible);
alter table HIS_MEDICINE modify (BID_NUM_ORDER visible);
alter table HIS_MEDICINE modify (BID_GROUP_CODE visible);
alter table HIS_MEDICINE modify (BID_PACKAGE_CODE visible);
alter table HIS_MEDICINE modify (MEDICINE_REGISTER_NUMBER visible);
alter table HIS_MEDICINE modify (MEDICINE_BYT_NUM_ORDER visible);
alter table HIS_MEDICINE modify (MEDICINE_TCY_NUM_ORDER visible);
alter table HIS_MEDICINE modify (MEDICINE_IS_STAR_MARK visible);

ALTER TABLE HIS_TREATMENT 
ADD (TDL_PATIENT_PROVINCE_CODE VARCHAR2(3) );

ALTER TABLE HIS_SERVICE_REQ 
ADD (TDL_PATIENT_PROVINCE_CODE VARCHAR2(3) ); --neu bi loi da ton tai thi ko sao

UPDATE HIS_TREATMENT A SET 
A.TDL_PATIENT_PROVINCE_CODE = (SELECT B.PROVINCE_CODE FROM HIS_PATIENT B WHERE A.PATIENT_ID = B.ID FETCH FIRST ROW ONLY);

UPDATE HIS_SERVICE_REQ A SET 
A.TDL_PATIENT_PROVINCE_CODE = (SELECT B.PROVINCE_CODE FROM HIS_PATIENT B WHERE A.TDL_PATIENT_ID = B.ID FETCH FIRST ROW ONLY);

alter table HIS_TREATMENT modify (TDL_PATIENT_MILITARY_RANK_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NATIONAL_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_FIRST_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_LAST_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_HAS_NOT_DAY_DOB invisible);
alter table HIS_TREATMENT modify (VIR_PATIENT_NAME invisible);
alter table HIS_TREATMENT modify (TDL_PATIENT_MILITARY_RANK_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_NATIONAL_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_FIRST_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_LAST_NAME visible);
alter table HIS_TREATMENT modify (TDL_PATIENT_HAS_NOT_DAY_DOB visible);
alter table HIS_TREATMENT modify (VIR_PATIENT_NAME visible);

alter table HIS_SERVICE_REQ modify (TDL_PATIENT_MILITARY_RANK_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NATIONAL_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_FIRST_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_LAST_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_HAS_NOT_DAY_DOB invisible);
alter table HIS_SERVICE_REQ modify (VIR_PATIENT_NAME invisible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_MILITARY_RANK_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_NATIONAL_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_FIRST_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_LAST_NAME visible);
alter table HIS_SERVICE_REQ modify (TDL_PATIENT_HAS_NOT_DAY_DOB visible);
alter table HIS_SERVICE_REQ modify (VIR_PATIENT_NAME visible);

CREATE OR REPLACE VIEW V_HIS_TREATMENT
AS SELECT /*+ PARALLEL(5) */ TREA.*,
TRRE.TREATMENT_RESULT_CODE,TRRE.TREATMENT_RESULT_NAME,
TETY.TREATMENT_END_TYPE_CODE,TETY.TREATMENT_END_TYPE_NAME,
ROOM.ROOM_CODE AS END_ROOM_CODE,ROOM.ROOM_NAME AS END_ROOM_NAME,
DEPA.DEPARTMENT_CODE AS END_DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME AS END_DEPARTMENT_NAME,
OWTY.OWE_TYPE_CODE,OWTY.OWE_TYPE_NAME,
DSE.DATA_STORE_CODE,DSE.DATA_STORE_NAME
FROM HIS_TREATMENT TREA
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
AS SELECT /*+ PARALLEL(5) */ TREA.*,
(
 SELECT NVL(SUM(TRAN.AMOUNT),0)
 FROM HIS_TRANSACTION TRAN
 WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND TRAN.TRANSACTION_TYPE_ID = 3 --BILL
) AS TOTAL_BILL_AMOUNT,
(
 SELECT NVL(SUM(BILL.KC_AMOUNT),0)
 FROM HIS_TRANSACTION TRAN JOIN HIS_BILL BILL ON TRAN.ID = BILL.TRANSACTION_ID
 WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1) AND BILL.KC_AMOUNT IS NOT NULL
) AS TOTAL_BILL_TRANSFER_AMOUNT,
(
 SELECT NVL(SUM(BILL.EXEMPTION),0)
 FROM HIS_TRANSACTION TRAN JOIN HIS_BILL BILL ON TRAN.ID = BILL.TRANSACTION_ID
 WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1)
) AS TOTAL_BILL_EXEMPTION,
(
 SELECT NVL(SUM(BIFU.AMOUNT),0)
 FROM HIS_TRANSACTION TRAN JOIN HIS_BILL BILL ON TRAN.ID = BILL.TRANSACTION_ID
 JOIN HIS_BILL_FUND BIFU ON BILL.ID = BIFU.BILL_ID
 WHERE TRAN.TREATMENT_ID = TREA.ID AND (TRAN.IS_CANCEL IS NULL OR TRAN.IS_CANCEL <> 1)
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
 WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.IS_DELETE <> 1 OR SESE.IS_DELETE IS NULL)
) AS TOTAL_PRICE,
(
 SELECT NVL(SUM(SESE.VIR_TOTAL_HEIN_PRICE),0)
 FROM HIS_SERE_SERV SESE
 WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.IS_DELETE <> 1 OR SESE.IS_DELETE IS NULL)
) AS TOTAL_HEIN_PRICE,
(
 SELECT NVL(SUM(SESE.VIR_TOTAL_PATIENT_PRICE),0)
 FROM HIS_SERE_SERV SESE
 WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.IS_DELETE <> 1 OR SESE.IS_DELETE IS NULL)
) AS TOTAL_PATIENT_PRICE,
(
 SELECT NVL(SUM(SESE.DISCOUNT),0)
 FROM HIS_SERE_SERV SESE
 WHERE SESE.TDL_TREATMENT_ID = TREA.ID AND (SESE.IS_DELETE <> 1 OR SESE.IS_DELETE IS NULL)
) AS TOTAL_DISCOUNT
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_FEE
ADD CONSTRAINT V_HIS_TREATMENT_FEE_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_1
AS SELECT /*+ PARALLEL(5) */ TREA.*,
(SELECT COUNT(1) FROM HIS_PATIENT_TYPE_ALTER B WHERE B.TREATMENT_ID = TREA.ID AND B.HEIN_CARD_NUMBER IS NOT NULL) AS COUNT_PATY_ALTER_BHYT,
(SELECT COUNT(1) FROM HIS_HEIN_APPROVAL WHERE TREATMENT_ID = TREA.ID AND IS_DELETE <> 1) AS COUNT_HEIN_APPROVAL,
(SELECT COUNT(1) FROM HIS_HEIN_APPROVAL WHERE TREATMENT_ID = TREA.ID AND IS_DELETE <> 1 AND XML_URL IS NULL) AS COUNT_XML_URL_NULL
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_1
ADD CONSTRAINT V_HIS_TREATMENT_1_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_2
AS SELECT /*+ PARALLEL(5) */ TRFE.*,
(SELECT C.PATIENT_TYPE_NAME
FROM HIS_PATIENT_TYPE_ALTER A 
JOIN HIS_PATIENT_TYPE C ON A.PATIENT_TYPE_ID = C.ID
WHERE A.TREATMENT_ID = TRFE.ID ORDER BY A.LOG_TIME DESC FETCH FIRST ROWS ONLY) AS PATIENT_TYPE_NAME,
(SELECT A.HEIN_CARD_NUMBER || '_' || A.HEIN_CARD_FROM_TIME || '_' || A.HEIN_CARD_TO_TIME || '_' || A.HNCODE
FROM HIS_PATIENT_TYPE_ALTER A WHERE A.TREATMENT_ID = TRFE.ID ORDER BY A.LOG_TIME DESC FETCH FIRST ROWS ONLY) AS BHYT_CARD
FROM V_HIS_TREATMENT_FEE TRFE;

ALTER VIEW V_HIS_TREATMENT_2
ADD CONSTRAINT V_HIS_TREATMENT_2_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_3
AS SELECT /*+ PARALLEL(5) */ TREA.*,
DEPA.DEPARTMENT_CODE AS END_DEPARTMENT_CODE,DEPA.DEPARTMENT_NAME AS END_DEPARTMENT_NAME,DEPA.BHYT_CODE AS END_BHYT_CODE,
(SELECT ACCIDENT_HURT_TYPE_ID FROM HIS_ACCIDENT_HURT WHERE TREATMENT_ID = TREA.ID FETCH FIRST ROW ONLY) AS ACCIDENT_HURT_TYPE_ID
FROM HIS_TREATMENT TREA
LEFT JOIN HIS_DEPARTMENT DEPA ON TREA.END_DEPARTMENT_ID = DEPA.ID;

ALTER VIEW V_HIS_TREATMENT_3
ADD CONSTRAINT V_HIS_TREATMENT_3_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_4
AS SELECT /*+ PARALLEL(5) */ TREA.*,
TRET.TREATMENT_END_TYPE_NAME,
(SELECT A.DEPARTMENT_ID FROM HIS_DEPARTMENT_TRAN A WHERE A.TREATMENT_ID = TREA.ID AND A.DEPARTMENT_IN_TIME IS NOT NULL ORDER BY A.DEPARTMENT_IN_TIME DESC FETCH FIRST ROW ONLY) CURRENT_DEPARTMENT_ID
FROM HIS_TREATMENT TREA
LEFT JOIN HIS_TREATMENT_END_TYPE TRET ON TREA.TREATMENT_END_TYPE_ID = TRET.ID;

ALTER VIEW V_HIS_TREATMENT_4
ADD CONSTRAINT V_HIS_TREATMENT_4_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_6
AS SELECT /*+ PARALLEL(5) */ TRFE.*,
TRBR.BED_ROOM_ID,TRBR.ADD_TIME,TRBR.REMOVE_TIME,
BERO.ROOM_ID,
ROOM.DEPARTMENT_ID
FROM V_HIS_TREATMENT_FEE TRFE
JOIN HIS_TREATMENT_BED_ROOM TRBR ON TRBR.TREATMENT_ID = TRFE.ID
JOIN HIS_BED_ROOM BERO ON TRBR.BED_ROOM_ID = BERO.ID
JOIN HIS_ROOM ROOM ON BERO.ROOM_ID = ROOM.ID;

ALTER VIEW V_HIS_TREATMENT_6
ADD CONSTRAINT V_HIS_TREATMENT_6_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_7
AS SELECT /*+ PARALLEL(5) */ TREA.*,
(SELECT C.PATIENT_TYPE_CODE || '_' || A.HEIN_MEDI_ORG_CODE || '_' || A.RIGHT_ROUTE_TYPE_CODE
FROM HIS_PATIENT_TYPE_ALTER A
JOIN HIS_PATIENT_TYPE C ON A.PATIENT_TYPE_ID = C.ID
WHERE A.TREATMENT_ID = TREA.ID AND A.LOG_TIME <= TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')
ORDER BY A.LOG_TIME DESC FETCH FIRST ROWS ONLY) AS PATIENT_TYPE
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_7
ADD CONSTRAINT V_HIS_TREATMENT_7_ PRIMARY KEY 
(
  ID 
)
DISABLE;

CREATE OR REPLACE VIEW V_HIS_TREATMENT_8
AS SELECT /*+ PARALLEL(5) */ TREA.*,
(SELECT C.PATIENT_TYPE_NAME
FROM HIS_PATIENT_TYPE_ALTER A 
JOIN HIS_PATIENT_TYPE C ON A.PATIENT_TYPE_ID = C.ID
WHERE A.TREATMENT_ID = TREA.ID ORDER BY A.LOG_TIME DESC FETCH FIRST ROWS ONLY) AS PATIENT_TYPE_NAME,
(SELECT A.HEIN_CARD_NUMBER || '_' || A.HEIN_CARD_FROM_TIME || '_' || A.HEIN_CARD_TO_TIME || '_' || A.HNCODE
FROM HIS_PATIENT_TYPE_ALTER A WHERE A.TREATMENT_ID = TREA.ID
ORDER BY A.LOG_TIME DESC FETCH FIRST ROWS ONLY) AS BHYT_CARD
FROM HIS_TREATMENT TREA;

ALTER VIEW V_HIS_TREATMENT_8
ADD CONSTRAINT V_HIS_TREATMENT_8_ PRIMARY KEY 
(
  ID 
)
DISABLE;