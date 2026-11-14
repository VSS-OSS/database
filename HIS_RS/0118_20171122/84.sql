CREATE TABLE HIS_CO_TREATMENT 
(
  ID NUMBER(19) NOT NULL 
, CREATE_TIME NUMBER(14, 0) 
, MODIFY_TIME NUMBER(14, 0) 
, CREATOR VARCHAR2(50 BYTE) 
, MODIFIER VARCHAR2(50 BYTE) 
, APP_CREATOR VARCHAR2(50 BYTE) 
, APP_MODIFIER VARCHAR2(50 BYTE) 
, IS_ACTIVE NUMBER(2, 0) DEFAULT 1 
, IS_DELETE NUMBER(2, 0) DEFAULT 0 
, GROUP_CODE VARCHAR2(50 BYTE) 
, DEPARTMENT_TRAN_ID NUMBER(19) NOT NULL 
, DEPARTMENT_ID NUMBER(19) NOT NULL 
, START_TIME NUMBER(14) NOT NULL 
, FINISH_TIME NUMBER(14) 
, CONSTRAINT HIS_CO_TREATMENT_PK PRIMARY KEY 
  (
    ID 
  )
  ENABLE 
);

CREATE INDEX HIS_CO_TREATMENT_INDEX1 ON HIS_CO_TREATMENT (DEPARTMENT_TRAN_ID);

CREATE INDEX HIS_CO_TREATMENT_INDEX2 ON HIS_CO_TREATMENT (DEPARTMENT_ID);

ALTER TABLE HIS_CO_TREATMENT
ADD CONSTRAINT HIS_CO_TREATMENT_FK1 FOREIGN KEY
(
  DEPARTMENT_TRAN_ID 
)
REFERENCES HIS_DEPARTMENT_TRAN
(
  ID 
)
ENABLE;

ALTER TABLE HIS_CO_TREATMENT
ADD CONSTRAINT HIS_CO_TREATMENT_FK2 FOREIGN KEY
(
  DEPARTMENT_ID 
)
REFERENCES HIS_DEPARTMENT
(
  ID 
)
ENABLE;

CREATE SEQUENCE HIS_CO_TREATMENT_SEQ;

ALTER TABLE HIS_TREATMENT_BED_ROOM 
ADD (CO_TREATMENT_ID NUMBER(19) );

CREATE INDEX HIS_TREATMENT_BED_ROOM_INDEX4 ON HIS_TREATMENT_BED_ROOM (CO_TREATMENT_ID);

ALTER TABLE HIS_TREATMENT_BED_ROOM
ADD CONSTRAINT HIS_TREATMENT_BED_ROOM_FK4 FOREIGN KEY
(
  CO_TREATMENT_ID 
)
REFERENCES HIS_CO_TREATMENT
(
  ID 
)
ENABLE;

ALTER TABLE "HIS_RS"."HIS_CO_TREATMENT" ADD CONSTRAINT "HIS_CO_TREATMENT_CHK1" CHECK (LENGTH(START_TIME) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_CO_TREATMENT" ADD CONSTRAINT "HIS_CO_TREATMENT_CHK2" CHECK (LENGTH(FINISH_TIME) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_CO_TREATMENT" ADD CONSTRAINT "HIS_CO_TREATMENT_CHK3" CHECK (FINISH_TIME >= START_TIME) ENABLE;

alter table HIS_EXP_MEST modify (EXP_MEST_CODE invisible);
alter table HIS_EXP_MEST modify (EXP_MEST_TYPE_ID invisible);
alter table HIS_EXP_MEST modify (EXP_MEST_STT_ID invisible);
alter table HIS_EXP_MEST modify (MEDI_STOCK_ID invisible);
alter table HIS_EXP_MEST modify (MEDI_STOCK_PERIOD_ID invisible);
alter table HIS_EXP_MEST modify (EXP_LOGINNAME invisible);
alter table HIS_EXP_MEST modify (EXP_USERNAME invisible);
alter table HIS_EXP_MEST modify (EXP_TIME invisible);
alter table HIS_EXP_MEST modify (APPROVAL_LOGINNAME invisible);
alter table HIS_EXP_MEST modify (APPROVAL_USERNAME invisible);
alter table HIS_EXP_MEST modify (APPROVAL_TIME invisible);
alter table HIS_EXP_MEST modify (REQ_LOGINNAME invisible);
alter table HIS_EXP_MEST modify (REQ_USERNAME invisible);
alter table HIS_EXP_MEST modify (REQ_ROOM_ID invisible);
alter table HIS_EXP_MEST modify (REQ_DEPARTMENT_ID invisible);
alter table HIS_EXP_MEST modify (AGGR_EXP_MEST_ID invisible);
alter table HIS_EXP_MEST modify (DESCRIPTION invisible);
alter table HIS_EXP_MEST modify (SERVICE_REQ_ID invisible);
alter table HIS_EXP_MEST modify (AGGR_USE_TIME invisible);
alter table HIS_EXP_MEST modify (SUPPLIER_ID invisible);
alter table HIS_EXP_MEST modify (MANU_IMP_MEST_ID invisible);
alter table HIS_EXP_MEST modify (EXP_MEST_REASON_ID invisible);
alter table HIS_EXP_MEST modify (IMP_MEDI_STOCK_ID invisible);
alter table HIS_EXP_MEST modify (TDL_PATIENT_ID invisible);
alter table HIS_EXP_MEST modify (CLIENT_NAME invisible);
alter table HIS_EXP_MEST modify (DISCOUNT invisible);
alter table HIS_EXP_MEST modify (PRESCRIPTION_ID invisible);
alter table HIS_EXP_MEST modify (TDL_TREATMENT_ID invisible);
alter table HIS_EXP_MEST modify (SALE_PATIENT_TYPE_ID invisible);
alter table HIS_EXP_MEST modify (CLIENT_DOB invisible);
alter table HIS_EXP_MEST modify (CLIENT_GENDER_ID invisible);
alter table HIS_EXP_MEST modify (CLIENT_ADDRESS invisible);
alter table HIS_EXP_MEST modify (BILL_ID invisible);
alter table HIS_EXP_MEST modify (TDL_SERVICE_REQ_CODE invisible);
alter table HIS_EXP_MEST modify (EXP_MEST_CODE visible);
alter table HIS_EXP_MEST modify (EXP_MEST_TYPE_ID visible);
alter table HIS_EXP_MEST modify (EXP_MEST_STT_ID visible);
alter table HIS_EXP_MEST modify (MEDI_STOCK_ID visible);
alter table HIS_EXP_MEST modify (MEDI_STOCK_PERIOD_ID visible);
alter table HIS_EXP_MEST modify (EXP_LOGINNAME visible);
alter table HIS_EXP_MEST modify (EXP_USERNAME visible);
alter table HIS_EXP_MEST modify (EXP_TIME visible);
alter table HIS_EXP_MEST modify (APPROVAL_LOGINNAME visible);
alter table HIS_EXP_MEST modify (APPROVAL_USERNAME visible);
alter table HIS_EXP_MEST modify (APPROVAL_TIME visible);
alter table HIS_EXP_MEST modify (REQ_LOGINNAME visible);
alter table HIS_EXP_MEST modify (REQ_USERNAME visible);
alter table HIS_EXP_MEST modify (REQ_ROOM_ID visible);
alter table HIS_EXP_MEST modify (REQ_DEPARTMENT_ID visible);
alter table HIS_EXP_MEST modify (DESCRIPTION visible);
alter table HIS_EXP_MEST modify (EXP_MEST_REASON_ID visible);
alter table HIS_EXP_MEST modify (SERVICE_REQ_ID visible);
alter table HIS_EXP_MEST modify (TDL_TREATMENT_ID visible);
alter table HIS_EXP_MEST modify (TDL_SERVICE_REQ_CODE visible);
alter table HIS_EXP_MEST modify (IMP_MEDI_STOCK_ID visible);
alter table HIS_EXP_MEST modify (AGGR_EXP_MEST_ID visible);
alter table HIS_EXP_MEST modify (AGGR_USE_TIME visible);
alter table HIS_EXP_MEST modify (SUPPLIER_ID visible);
alter table HIS_EXP_MEST modify (MANU_IMP_MEST_ID visible);
alter table HIS_EXP_MEST modify (PRESCRIPTION_ID visible);
alter table HIS_EXP_MEST modify (BILL_ID visible);
alter table HIS_EXP_MEST modify (DISCOUNT visible);
alter table HIS_EXP_MEST modify (TDL_PATIENT_ID visible);
alter table HIS_EXP_MEST modify (CLIENT_NAME visible);
alter table HIS_EXP_MEST modify (CLIENT_DOB visible);
alter table HIS_EXP_MEST modify (CLIENT_GENDER_ID visible);
alter table HIS_EXP_MEST modify (CLIENT_ADDRESS visible);
alter table HIS_EXP_MEST modify (SALE_PATIENT_TYPE_ID visible);
alter table HIS_IMP_MEST modify (IMP_MEST_CODE invisible);
alter table HIS_IMP_MEST modify (IMP_MEST_TYPE_ID invisible);
alter table HIS_IMP_MEST modify (IMP_MEST_STT_ID invisible);
alter table HIS_IMP_MEST modify (MEDI_STOCK_ID invisible);
alter table HIS_IMP_MEST modify (MEDI_STOCK_PERIOD_ID invisible);
alter table HIS_IMP_MEST modify (IMP_LOGINNAME invisible);
alter table HIS_IMP_MEST modify (IMP_USERNAME invisible);
alter table HIS_IMP_MEST modify (IMP_TIME invisible);
alter table HIS_IMP_MEST modify (APPROVAL_LOGINNAME invisible);
alter table HIS_IMP_MEST modify (APPROVAL_USERNAME invisible);
alter table HIS_IMP_MEST modify (APPROVAL_TIME invisible);
alter table HIS_IMP_MEST modify (REQ_LOGINNAME invisible);
alter table HIS_IMP_MEST modify (REQ_USERNAME invisible);
alter table HIS_IMP_MEST modify (REQ_ROOM_ID invisible);
alter table HIS_IMP_MEST modify (REQ_DEPARTMENT_ID invisible);
alter table HIS_IMP_MEST modify (AGGR_IMP_MEST_ID invisible);
alter table HIS_IMP_MEST modify (DESCRIPTION invisible);
alter table HIS_IMP_MEST modify (CHMS_EXP_MEST_ID invisible);
alter table HIS_IMP_MEST modify (SUPPLIER_ID invisible);
alter table HIS_IMP_MEST modify (DOCUMENT_NUMBER invisible);
alter table HIS_IMP_MEST modify (DOCUMENT_DATE invisible);
alter table HIS_IMP_MEST modify (DELIVERER invisible);
alter table HIS_IMP_MEST modify (DISCOUNT_RATIO invisible);
alter table HIS_IMP_MEST modify (DISCOUNT invisible);
alter table HIS_IMP_MEST modify (BID_ID invisible);
alter table HIS_IMP_MEST modify (DOCUMENT_PRICE invisible);
alter table HIS_IMP_MEST modify (MOBA_EXP_MEST_ID invisible);
alter table HIS_IMP_MEST modify (TDL_TREATMENT_ID invisible);
alter table HIS_IMP_MEST modify (IMP_MEST_CODE visible);
alter table HIS_IMP_MEST modify (IMP_MEST_TYPE_ID visible);
alter table HIS_IMP_MEST modify (IMP_MEST_STT_ID visible);
alter table HIS_IMP_MEST modify (MEDI_STOCK_ID visible);
alter table HIS_IMP_MEST modify (MEDI_STOCK_PERIOD_ID visible);
alter table HIS_IMP_MEST modify (IMP_LOGINNAME visible);
alter table HIS_IMP_MEST modify (IMP_USERNAME visible);
alter table HIS_IMP_MEST modify (IMP_TIME visible);
alter table HIS_IMP_MEST modify (APPROVAL_LOGINNAME visible);
alter table HIS_IMP_MEST modify (APPROVAL_USERNAME visible);
alter table HIS_IMP_MEST modify (APPROVAL_TIME visible);
alter table HIS_IMP_MEST modify (REQ_LOGINNAME visible);
alter table HIS_IMP_MEST modify (REQ_USERNAME visible);
alter table HIS_IMP_MEST modify (REQ_ROOM_ID visible);
alter table HIS_IMP_MEST modify (REQ_DEPARTMENT_ID visible);
alter table HIS_IMP_MEST modify (DESCRIPTION visible);
alter table HIS_IMP_MEST modify (CHMS_EXP_MEST_ID visible);
alter table HIS_IMP_MEST modify (AGGR_IMP_MEST_ID visible);
alter table HIS_IMP_MEST modify (MOBA_EXP_MEST_ID visible);
alter table HIS_IMP_MEST modify (BID_ID visible);
alter table HIS_IMP_MEST modify (SUPPLIER_ID visible);
alter table HIS_IMP_MEST modify (DOCUMENT_NUMBER visible);
alter table HIS_IMP_MEST modify (DOCUMENT_DATE visible);
alter table HIS_IMP_MEST modify (DOCUMENT_PRICE visible);
alter table HIS_IMP_MEST modify (DISCOUNT visible);
alter table HIS_IMP_MEST modify (DISCOUNT_RATIO visible);
alter table HIS_IMP_MEST modify (DELIVERER visible);
alter table HIS_IMP_MEST modify (TDL_TREATMENT_ID visible);

alter table HIS_MEDICINE_TYPE modify (MEDICINE_TYPE_CODE invisible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_TYPE_NAME invisible);
alter table HIS_MEDICINE_TYPE modify (SERVICE_ID invisible);
alter table HIS_MEDICINE_TYPE modify (PARENT_ID invisible);
alter table HIS_MEDICINE_TYPE modify (IS_LEAF invisible);
alter table HIS_MEDICINE_TYPE modify (NUM_ORDER invisible);
alter table HIS_MEDICINE_TYPE modify (MANUFACTURER_ID invisible);
alter table HIS_MEDICINE_TYPE modify (IS_STOP_IMP invisible);
alter table HIS_MEDICINE_TYPE modify (IMP_PRICE invisible);
alter table HIS_MEDICINE_TYPE modify (IMP_VAT_RATIO invisible);
alter table HIS_MEDICINE_TYPE modify (INTERNAL_PRICE invisible);
alter table HIS_MEDICINE_TYPE modify (ALERT_EXPIRED_DATE invisible);
alter table HIS_MEDICINE_TYPE modify (ALERT_MIN_IN_STOCK invisible);
alter table HIS_MEDICINE_TYPE modify (IS_ANTIBIOTIC invisible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_TYPE_PROPRIETARY_NAME invisible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_USE_FORM_ID invisible);
alter table HIS_MEDICINE_TYPE modify (TUTORIAL invisible);
alter table HIS_MEDICINE_TYPE modify (DESCRIPTION invisible);
alter table HIS_MEDICINE_TYPE modify (NATIONAL_NAME invisible);
alter table HIS_MEDICINE_TYPE modify (PACKING_TYPE_ID invisible);
alter table HIS_MEDICINE_TYPE modify (CONCENTRA invisible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_LINE_ID invisible);
alter table HIS_MEDICINE_TYPE modify (USE_ON_DAY invisible);
alter table HIS_MEDICINE_TYPE modify (IS_NEUROLOGICAL invisible);
alter table HIS_MEDICINE_TYPE modify (IS_ADDICTIVE invisible);
alter table HIS_MEDICINE_TYPE modify (BYT_NUM_ORDER invisible);
alter table HIS_MEDICINE_TYPE modify (REGISTER_NUMBER invisible);
alter table HIS_MEDICINE_TYPE modify (TCY_NUM_ORDER invisible);
alter table HIS_MEDICINE_TYPE modify (IS_STAR_MARK invisible);
alter table HIS_MEDICINE_TYPE modify (ACTIVE_INGR_BHYT_CODE invisible);
alter table HIS_MEDICINE_TYPE modify (ACTIVE_INGR_BHYT_NAME invisible);
alter table HIS_MEDICINE_TYPE modify (ALERT_MAX_IN_TREATMENT invisible);
alter table HIS_MEDICINE_TYPE modify (IS_ALLOW_ODD invisible);
alter table HIS_MEDICINE_TYPE modify (IS_FUNCTIONAL_FOOD invisible);
alter table HIS_MEDICINE_TYPE modify (IS_REQUIRE_HSD invisible);
alter table HIS_MEDICINE_TYPE modify (MEMA_GROUP_ID invisible);
alter table HIS_MEDICINE_TYPE modify (TDL_SERVICE_UNIT_ID invisible);

alter table HIS_MEDICINE_TYPE modify (MEDICINE_TYPE_CODE visible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_TYPE_NAME visible);
alter table HIS_MEDICINE_TYPE modify (SERVICE_ID visible);
alter table HIS_MEDICINE_TYPE modify (PARENT_ID visible);
alter table HIS_MEDICINE_TYPE modify (IS_LEAF visible);
alter table HIS_MEDICINE_TYPE modify (NUM_ORDER visible);
alter table HIS_MEDICINE_TYPE modify (CONCENTRA visible);
alter table HIS_MEDICINE_TYPE modify (ACTIVE_INGR_BHYT_CODE visible);
alter table HIS_MEDICINE_TYPE modify (ACTIVE_INGR_BHYT_NAME visible);
alter table HIS_MEDICINE_TYPE modify (REGISTER_NUMBER visible);
alter table HIS_MEDICINE_TYPE modify (PACKING_TYPE_ID visible);
alter table HIS_MEDICINE_TYPE modify (MANUFACTURER_ID visible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_USE_FORM_ID visible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_LINE_ID visible);
alter table HIS_MEDICINE_TYPE modify (TDL_SERVICE_UNIT_ID visible);
alter table HIS_MEDICINE_TYPE modify (NATIONAL_NAME visible);
alter table HIS_MEDICINE_TYPE modify (TUTORIAL visible);
alter table HIS_MEDICINE_TYPE modify (IMP_PRICE visible);
alter table HIS_MEDICINE_TYPE modify (IMP_VAT_RATIO visible);
alter table HIS_MEDICINE_TYPE modify (INTERNAL_PRICE visible);
alter table HIS_MEDICINE_TYPE modify (ALERT_MAX_IN_TREATMENT visible);
alter table HIS_MEDICINE_TYPE modify (ALERT_EXPIRED_DATE visible);
alter table HIS_MEDICINE_TYPE modify (ALERT_MIN_IN_STOCK visible);
alter table HIS_MEDICINE_TYPE modify (IS_ANTIBIOTIC visible);
alter table HIS_MEDICINE_TYPE modify (IS_NEUROLOGICAL visible);
alter table HIS_MEDICINE_TYPE modify (IS_ADDICTIVE visible);
alter table HIS_MEDICINE_TYPE modify (IS_STOP_IMP visible);
alter table HIS_MEDICINE_TYPE modify (IS_STAR_MARK visible);
alter table HIS_MEDICINE_TYPE modify (IS_ALLOW_ODD visible);
alter table HIS_MEDICINE_TYPE modify (IS_FUNCTIONAL_FOOD visible);
alter table HIS_MEDICINE_TYPE modify (IS_REQUIRE_HSD visible);
alter table HIS_MEDICINE_TYPE modify (USE_ON_DAY visible);
alter table HIS_MEDICINE_TYPE modify (DESCRIPTION visible);
alter table HIS_MEDICINE_TYPE modify (MEMA_GROUP_ID visible);
alter table HIS_MEDICINE_TYPE modify (BYT_NUM_ORDER visible);
alter table HIS_MEDICINE_TYPE modify (TCY_NUM_ORDER visible);
alter table HIS_MEDICINE_TYPE modify (MEDICINE_TYPE_PROPRIETARY_NAME visible);

alter table HIS_MATERIAL_TYPE modify (MANUFACTURER_ID invisible);
alter table HIS_MATERIAL_TYPE modify (IS_STOP_IMP invisible);
alter table HIS_MATERIAL_TYPE modify (IMP_PRICE invisible);
alter table HIS_MATERIAL_TYPE modify (IMP_VAT_RATIO invisible);
alter table HIS_MATERIAL_TYPE modify (INTERNAL_PRICE invisible);
alter table HIS_MATERIAL_TYPE modify (ALERT_EXPIRED_DATE invisible);
alter table HIS_MATERIAL_TYPE modify (ALERT_MIN_IN_STOCK invisible);
alter table HIS_MATERIAL_TYPE modify (DESCRIPTION invisible);
alter table HIS_MATERIAL_TYPE modify (NATIONAL_NAME invisible);
alter table HIS_MATERIAL_TYPE modify (PACKING_TYPE_ID invisible);
alter table HIS_MATERIAL_TYPE modify (IS_CHEMICAL_SUBSTANCE invisible);
alter table HIS_MATERIAL_TYPE modify (CONCENTRA invisible);
alter table HIS_MATERIAL_TYPE modify (IS_ALLOW_ODD invisible);
alter table HIS_MATERIAL_TYPE modify (IS_IN_KTC_FEE invisible);
alter table HIS_MATERIAL_TYPE modify (IS_STENT invisible);
alter table HIS_MATERIAL_TYPE modify (IS_AUTO_EXPEND invisible);
alter table HIS_MATERIAL_TYPE modify (IS_REQUIRE_HSD invisible);
alter table HIS_MATERIAL_TYPE modify (MEMA_GROUP_ID invisible);
alter table HIS_MATERIAL_TYPE modify (TDL_SERVICE_UNIT_ID invisible);
--
alter table HIS_MATERIAL_TYPE modify (CONCENTRA visible);
alter table HIS_MATERIAL_TYPE modify (PACKING_TYPE_ID visible);
alter table HIS_MATERIAL_TYPE modify (MANUFACTURER_ID visible);
alter table HIS_MATERIAL_TYPE modify (TDL_SERVICE_UNIT_ID visible);
alter table HIS_MATERIAL_TYPE modify (NATIONAL_NAME visible);
alter table HIS_MATERIAL_TYPE modify (IMP_PRICE visible);
alter table HIS_MATERIAL_TYPE modify (IMP_VAT_RATIO visible);
alter table HIS_MATERIAL_TYPE modify (INTERNAL_PRICE visible);
alter table HIS_MATERIAL_TYPE modify (ALERT_EXPIRED_DATE visible);
alter table HIS_MATERIAL_TYPE modify (ALERT_MIN_IN_STOCK visible);
alter table HIS_MATERIAL_TYPE modify (IS_CHEMICAL_SUBSTANCE visible);
alter table HIS_MATERIAL_TYPE modify (IS_AUTO_EXPEND visible);
alter table HIS_MATERIAL_TYPE modify (IS_STENT visible);
alter table HIS_MATERIAL_TYPE modify (IS_IN_KTC_FEE visible);
alter table HIS_MATERIAL_TYPE modify (IS_ALLOW_ODD visible);
alter table HIS_MATERIAL_TYPE modify (IS_STOP_IMP visible);
alter table HIS_MATERIAL_TYPE modify (IS_REQUIRE_HSD visible);
alter table HIS_MATERIAL_TYPE modify (DESCRIPTION visible);
alter table HIS_MATERIAL_TYPE modify (MEMA_GROUP_ID visible);

CREATE OR REPLACE VIEW V_HIS_SERE_SERV_1
AS SELECT /*+ PARALLEL(5) */ SESE.*,
SERE.INTRUCTION_TIME,SERE.FINISH_TIME,SERE.SERVICE_REQ_STT_ID,
DEPA.BRANCH_ID AS EXECUTE_BRANCH_ID
FROM HIS_SERE_SERV SESE
JOIN HIS_SERVICE_REQ SERE ON SESE.SERVICE_REQ_ID = SERE.ID
JOIN HIS_DEPARTMENT DEPA ON SESE.TDL_EXECUTE_DEPARTMENT_ID = DEPA.ID
WHERE (SESE.SERVICE_REQ_ID IS NOT NULL);

ALTER VIEW V_HIS_SERE_SERV_1
ADD CONSTRAINT V_HIS_SERE_SERV_1_ PRIMARY KEY 
(
  ID 
)
DISABLE;

ALTER TABLE HIS_TREATMENT  
MODIFY (TDL_PATIENT_GENDER_ID NOT NULL);

ALTER TABLE HIS_TREATMENT  
MODIFY (TDL_PATIENT_GENDER_NAME NOT NULL);

