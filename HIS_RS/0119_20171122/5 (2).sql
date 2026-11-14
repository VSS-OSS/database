select count(1) from his_exp_mest_blty where in_request = 1; --phai bang 0

ALTER TABLE HIS_EXP_MEST_BLTY 
DROP CONSTRAINT HIS_EXP_MEST_BLTY_UK1;

ALTER TABLE HIS_EXP_MEST_BLTY 
DROP COLUMN IN_REQUEST;

ALTER TABLE HIS_EXP_MEST_BLTY 
DROP COLUMN IN_EXECUTE;

ALTER TABLE HIS_EXP_MEST_BLTY
ADD CONSTRAINT HIS_EXP_MEST_BLTY_UK1 UNIQUE 
(
  EXP_MEST_ID 
, BLOOD_TYPE_ID 
)
ENABLE;

alter table HIS_EXP_MEST_BLTY modify (EXP_MEST_ID invisible);
alter table HIS_EXP_MEST_BLTY modify (BLOOD_TYPE_ID invisible);
alter table HIS_EXP_MEST_BLTY modify (AMOUNT invisible);
alter table HIS_EXP_MEST_BLTY modify (NUM_ORDER invisible);
alter table HIS_EXP_MEST_BLTY modify (BLOOD_ABO_ID invisible);
alter table HIS_EXP_MEST_BLTY modify (BLOOD_RH_ID invisible);
alter table HIS_EXP_MEST_BLTY modify (PATIENT_TYPE_ID invisible);
alter table HIS_EXP_MEST_BLTY modify (DESCRIPTION invisible);
alter table HIS_EXP_MEST_BLTY modify (EXP_MEST_ID visible);
alter table HIS_EXP_MEST_BLTY modify (BLOOD_TYPE_ID visible);
alter table HIS_EXP_MEST_BLTY modify (BLOOD_ABO_ID visible);
alter table HIS_EXP_MEST_BLTY modify (BLOOD_RH_ID visible);
alter table HIS_EXP_MEST_BLTY modify (PATIENT_TYPE_ID visible);
alter table HIS_EXP_MEST_BLTY modify (AMOUNT visible);
alter table HIS_EXP_MEST_BLTY modify (NUM_ORDER visible);
alter table HIS_EXP_MEST_BLTY modify (DESCRIPTION visible);

alter table HIS_EXP_MEST_MATERIAL modify (EXP_MEST_ID invisible);
alter table HIS_EXP_MEST_MATERIAL modify (MATERIAL_ID invisible);
alter table HIS_EXP_MEST_MATERIAL modify (AMOUNT invisible);
alter table HIS_EXP_MEST_MATERIAL modify (PRICE invisible);
alter table HIS_EXP_MEST_MATERIAL modify (VAT_RATIO invisible);
alter table HIS_EXP_MEST_MATERIAL modify (MATERIAL_BEAN_ID invisible);
alter table HIS_EXP_MEST_MATERIAL modify (MATERIAL_PATY_ID invisible);
alter table HIS_EXP_MEST_MATERIAL modify (IN_REQUEST invisible);
alter table HIS_EXP_MEST_MATERIAL modify (IN_EXECUTE invisible);
alter table HIS_EXP_MEST_MATERIAL modify (JSON_MATERIAL_BEAN_ID invisible);
alter table HIS_EXP_MEST_MATERIAL modify (DISCOUNT invisible);
alter table HIS_EXP_MEST_MATERIAL modify (CREATOR_AMOUNT invisible);
alter table HIS_EXP_MEST_MATERIAL modify (DESCRIPTION invisible);
alter table HIS_EXP_MEST_MATERIAL modify (NUM_ORDER invisible);
alter table HIS_EXP_MEST_MATERIAL modify (IS_EXPEND invisible);
alter table HIS_EXP_MEST_MATERIAL modify (PRESCRIPTION_ID invisible);
alter table HIS_EXP_MEST_MATERIAL modify (EXP_MEST_ID visible);
alter table HIS_EXP_MEST_MATERIAL modify (MATERIAL_ID visible);
alter table HIS_EXP_MEST_MATERIAL modify (MATERIAL_BEAN_ID visible);
alter table HIS_EXP_MEST_MATERIAL modify (PRESCRIPTION_ID visible);
alter table HIS_EXP_MEST_MATERIAL modify (AMOUNT visible);
alter table HIS_EXP_MEST_MATERIAL modify (PRICE visible);
alter table HIS_EXP_MEST_MATERIAL modify (VAT_RATIO visible);
alter table HIS_EXP_MEST_MATERIAL modify (DESCRIPTION visible);
alter table HIS_EXP_MEST_MATERIAL modify (NUM_ORDER visible);
alter table HIS_EXP_MEST_MATERIAL modify (IS_EXPEND visible);
alter table HIS_EXP_MEST_MATERIAL modify (DISCOUNT visible);
alter table HIS_EXP_MEST_MATERIAL modify (JSON_MATERIAL_BEAN_ID visible);
alter table HIS_EXP_MEST_MATERIAL modify (MATERIAL_PATY_ID visible);
alter table HIS_EXP_MEST_MATERIAL modify (IN_REQUEST visible);
alter table HIS_EXP_MEST_MATERIAL modify (IN_EXECUTE visible);
alter table HIS_EXP_MEST_MATERIAL modify (CREATOR_AMOUNT visible);

alter table HIS_EXP_MEST_MEDICINE modify (EXP_MEST_ID invisible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_ID invisible);
alter table HIS_EXP_MEST_MEDICINE modify (AMOUNT invisible);
alter table HIS_EXP_MEST_MEDICINE modify (PRICE invisible);
alter table HIS_EXP_MEST_MEDICINE modify (VAT_RATIO invisible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_BEAN_ID invisible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_PATY_ID invisible);
alter table HIS_EXP_MEST_MEDICINE modify (TUTORIAL invisible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_USE_FORM_ID invisible);
alter table HIS_EXP_MEST_MEDICINE modify (IN_REQUEST invisible);
alter table HIS_EXP_MEST_MEDICINE modify (IN_EXECUTE invisible);
alter table HIS_EXP_MEST_MEDICINE modify (JSON_MEDICINE_BEAN_ID invisible);
alter table HIS_EXP_MEST_MEDICINE modify (DISCOUNT invisible);
alter table HIS_EXP_MEST_MEDICINE modify (USE_TIME_TO invisible);
alter table HIS_EXP_MEST_MEDICINE modify (CREATOR_AMOUNT invisible);
alter table HIS_EXP_MEST_MEDICINE modify (DESCRIPTION invisible);
alter table HIS_EXP_MEST_MEDICINE modify (NUM_ORDER invisible);
alter table HIS_EXP_MEST_MEDICINE modify (IS_EXPEND invisible);
alter table HIS_EXP_MEST_MEDICINE modify (PRESCRIPTION_ID invisible);
alter table HIS_EXP_MEST_MEDICINE modify (EXP_MEST_ID visible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_ID visible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_BEAN_ID visible);
alter table HIS_EXP_MEST_MEDICINE modify (PRESCRIPTION_ID visible);
alter table HIS_EXP_MEST_MEDICINE modify (AMOUNT visible);
alter table HIS_EXP_MEST_MEDICINE modify (PRICE visible);
alter table HIS_EXP_MEST_MEDICINE modify (VAT_RATIO visible);
alter table HIS_EXP_MEST_MEDICINE modify (DESCRIPTION visible);
alter table HIS_EXP_MEST_MEDICINE modify (NUM_ORDER visible);
alter table HIS_EXP_MEST_MEDICINE modify (IS_EXPEND visible);
alter table HIS_EXP_MEST_MEDICINE modify (DISCOUNT visible);
alter table HIS_EXP_MEST_MEDICINE modify (USE_TIME_TO visible);
alter table HIS_EXP_MEST_MEDICINE modify (TUTORIAL visible);
alter table HIS_EXP_MEST_MEDICINE modify (JSON_MEDICINE_BEAN_ID visible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_PATY_ID visible);
alter table HIS_EXP_MEST_MEDICINE modify (CREATOR_AMOUNT visible);
alter table HIS_EXP_MEST_MEDICINE modify (MEDICINE_USE_FORM_ID visible);
alter table HIS_EXP_MEST_MEDICINE modify (IN_REQUEST visible);
alter table HIS_EXP_MEST_MEDICINE modify (IN_EXECUTE visible);

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP CONSTRAINT HIS_EXP_MEST_MEDICINE_CHK4;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP CONSTRAINT HIS_EXP_MEST_MEDICINE_CHK7;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP CONSTRAINT HIS_EXP_MEST_MEDICINE_FK4;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP CONSTRAINT HIS_EXP_MEST_MEDICINE_FK5;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP COLUMN MEDICINE_PATY_ID;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP COLUMN CREATOR_AMOUNT;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP COLUMN MEDICINE_USE_FORM_ID;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP COLUMN IN_REQUEST;

ALTER TABLE HIS_EXP_MEST_MEDICINE 
DROP COLUMN IN_EXECUTE;

ALTER TABLE HIS_EXP_MEST_MATERIAL 
DROP CONSTRAINT HIS_EXP_MEST_MATERIAL_CHK4;

ALTER TABLE HIS_EXP_MEST_MATERIAL 
DROP CONSTRAINT HIS_EXP_MEST_MATERIAL_FK4;

ALTER TABLE HIS_EXP_MEST_MATERIAL 
DROP COLUMN MATERIAL_PATY_ID;

ALTER TABLE HIS_EXP_MEST_MATERIAL 
DROP COLUMN IN_REQUEST;

ALTER TABLE HIS_EXP_MEST_MATERIAL 
DROP COLUMN IN_EXECUTE;

ALTER TABLE HIS_EXP_MEST_MATERIAL 
DROP COLUMN CREATOR_AMOUNT;

