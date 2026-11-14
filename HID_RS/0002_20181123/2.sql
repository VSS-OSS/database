ALTER TABLE HID_PERSON 
ADD (BORN_DISTRICT_NAME VARCHAR2(100) );

ALTER TABLE HID_PERSON 
ADD (BORN_COMMUNE_NAME VARCHAR2(100) );

ALTER TABLE HID_PERSON 
ADD (BORN_ADDRESS VARCHAR2(200) );

ALTER TABLE HID_PERSON ADD (VIR_BORN_ADDRESS AS (DECODE(BORN_ADDRESS,NULL,'',BORN_ADDRESS || ', ') || DECODE(BORN_COMMUNE_NAME,NULL,'',BORN_COMMUNE_NAME || ', ') || DECODE(BORN_DISTRICT_NAME,NULL,'',BORN_DISTRICT_NAME || ', ') || DECODE(BORN_PROVINCE_NAME,NULL,'',BORN_PROVINCE_NAME)));

alter table HID_PERSON modify (PERSON_CODE invisible);
alter table HID_PERSON modify (FIRST_NAME invisible);
alter table HID_PERSON modify (LAST_NAME invisible);
alter table HID_PERSON modify (NICK_NAME invisible);
alter table HID_PERSON modify (DOB invisible);
alter table HID_PERSON modify (IS_HAS_NOT_DAY_DOB invisible);
alter table HID_PERSON modify (GENDER_ID invisible);
alter table HID_PERSON modify (BLOOD_ABO_CODE invisible);
alter table HID_PERSON modify (BLOOD_RH_CODE invisible);
alter table HID_PERSON modify (CAREER_NAME invisible);
alter table HID_PERSON modify (BORN_PROVINCE_CODE invisible);
alter table HID_PERSON modify (BORN_PROVINCE_NAME invisible);
alter table HID_PERSON modify (BHYT_NUMBER invisible);
alter table HID_PERSON modify (CMND_NUMBER invisible);
alter table HID_PERSON modify (CMND_DATE invisible);
alter table HID_PERSON modify (CMND_PLACE invisible);
alter table HID_PERSON modify (CCCD_NUMBER invisible);
alter table HID_PERSON modify (CCCD_DATE invisible);
alter table HID_PERSON modify (CCCD_PLACE invisible);
alter table HID_PERSON modify (RELATIVE_NAME invisible);
alter table HID_PERSON modify (RELATIVE_TYPE invisible);
alter table HID_PERSON modify (RELATIVE_CMND_NUMBER invisible);
alter table HID_PERSON modify (RELATIVE_ADDRESS invisible);
alter table HID_PERSON modify (RELATIVE_MOBILE invisible);
alter table HID_PERSON modify (RELATIVE_PHONE invisible);
alter table HID_PERSON modify (MOTHER_CODE invisible);
alter table HID_PERSON modify (MOTHER_NAME invisible);
alter table HID_PERSON modify (FATHER_CODE invisible);
alter table HID_PERSON modify (FATHER_NAME invisible);
alter table HID_PERSON modify (CARD_CODE invisible);
alter table HID_PERSON modify (EMAIL invisible);
alter table HID_PERSON modify (MOBILE invisible);
alter table HID_PERSON modify (PHONE invisible);
alter table HID_PERSON modify (NATIONAL_NAME invisible);
alter table HID_PERSON modify (ETHNIC_NAME invisible);
alter table HID_PERSON modify (RELIGION_NAME invisible);
alter table HID_PERSON modify (HOUSEHOLD_CODE invisible);
alter table HID_PERSON modify (PROVINCE_NAME invisible);
alter table HID_PERSON modify (HOUSEHOLD_RELATION_NAME invisible);
alter table HID_PERSON modify (DISTRICT_NAME invisible);
alter table HID_PERSON modify (COMMUNE_NAME invisible);
alter table HID_PERSON modify (ADDRESS invisible);
alter table HID_PERSON modify (HT_PROVINCE_NAME invisible);
alter table HID_PERSON modify (HT_DISTRICT_NAME invisible);
alter table HID_PERSON modify (HT_COMMUNE_NAME invisible);
alter table HID_PERSON modify (HT_ADDRESS invisible);
alter table HID_PERSON modify (VIR_ADDRESS invisible);
alter table HID_PERSON modify (VIR_PERSON_NAME invisible);
alter table HID_PERSON modify (VIR_HT_ADDRESS invisible);
alter table HID_PERSON modify (BRANCH_CODE invisible);
alter table HID_PERSON modify (BRANCH_NAME invisible);
alter table HID_PERSON modify (BORN_DISTRICT_NAME invisible);
alter table HID_PERSON modify (BORN_COMMUNE_NAME invisible);
alter table HID_PERSON modify (BORN_ADDRESS invisible);
alter table HID_PERSON modify (VIR_BORN_ADDRESS invisible);



alter table HID_PERSON modify (PERSON_CODE visible);
alter table HID_PERSON modify (FIRST_NAME visible);
alter table HID_PERSON modify (LAST_NAME visible);
alter table HID_PERSON modify (VIR_PERSON_NAME visible);
alter table HID_PERSON modify (NICK_NAME visible);
alter table HID_PERSON modify (DOB visible);
alter table HID_PERSON modify (IS_HAS_NOT_DAY_DOB visible);
alter table HID_PERSON modify (GENDER_ID visible);
alter table HID_PERSON modify (CARD_CODE visible);
alter table HID_PERSON modify (BRANCH_CODE visible);
alter table HID_PERSON modify (BRANCH_NAME visible);



alter table HID_PERSON modify (BHYT_NUMBER visible);
alter table HID_PERSON modify (CMND_NUMBER visible);
alter table HID_PERSON modify (CMND_DATE visible);
alter table HID_PERSON modify (CMND_PLACE visible);
alter table HID_PERSON modify (CCCD_NUMBER visible);
alter table HID_PERSON modify (CCCD_DATE visible);
alter table HID_PERSON modify (CCCD_PLACE visible);
alter table HID_PERSON modify (EMAIL visible);
alter table HID_PERSON modify (MOBILE visible);
alter table HID_PERSON modify (PHONE visible);
alter table HID_PERSON modify (NATIONAL_NAME visible);
alter table HID_PERSON modify (ETHNIC_NAME visible);
alter table HID_PERSON modify (RELIGION_NAME visible);
alter table HID_PERSON modify (CAREER_NAME visible);
alter table HID_PERSON modify (BLOOD_ABO_CODE visible);
alter table HID_PERSON modify (BLOOD_RH_CODE visible);

alter table HID_PERSON modify (RELATIVE_NAME visible);
alter table HID_PERSON modify (RELATIVE_TYPE visible);
alter table HID_PERSON modify (RELATIVE_CMND_NUMBER visible);
alter table HID_PERSON modify (RELATIVE_ADDRESS visible);
alter table HID_PERSON modify (RELATIVE_MOBILE visible);
alter table HID_PERSON modify (RELATIVE_PHONE visible);
alter table HID_PERSON modify (MOTHER_CODE visible);
alter table HID_PERSON modify (MOTHER_NAME visible);
alter table HID_PERSON modify (FATHER_CODE visible);
alter table HID_PERSON modify (FATHER_NAME visible);
alter table HID_PERSON modify (HOUSEHOLD_CODE visible);
alter table HID_PERSON modify (HOUSEHOLD_RELATION_NAME visible);

alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (DISTRICT_NAME visible);
alter table HID_PERSON modify (COMMUNE_NAME visible);
alter table HID_PERSON modify (ADDRESS visible);
alter table HID_PERSON modify (VIR_ADDRESS visible);

alter table HID_PERSON modify (HT_PROVINCE_NAME visible);
alter table HID_PERSON modify (HT_DISTRICT_NAME visible);
alter table HID_PERSON modify (HT_COMMUNE_NAME visible);
alter table HID_PERSON modify (HT_ADDRESS visible);
alter table HID_PERSON modify (VIR_HT_ADDRESS visible);

alter table HID_PERSON modify (BORN_PROVINCE_CODE visible);
alter table HID_PERSON modify (BORN_PROVINCE_NAME visible);
alter table HID_PERSON modify (BORN_DISTRICT_NAME visible);
alter table HID_PERSON modify (BORN_COMMUNE_NAME visible);
alter table HID_PERSON modify (BORN_ADDRESS visible);
alter table HID_PERSON modify (VIR_BORN_ADDRESS visible);

ALTER TABLE HID_PERSON 
ADD (HOH_NAME VARCHAR2(100) );

ALTER TABLE HID_PERSON  
MODIFY (HOUSEHOLD_CODE VARCHAR2(10 BYTE) );

COMMENT ON COLUMN HID_PERSON.HOH_NAME IS 'Ten chu ho ';

alter table HID_PERSON modify (PROVINCE_NAME invisible);
alter table HID_PERSON modify (DISTRICT_NAME invisible);
alter table HID_PERSON modify (COMMUNE_NAME invisible);
alter table HID_PERSON modify (ADDRESS invisible);
alter table HID_PERSON modify (VIR_ADDRESS invisible);
alter table HID_PERSON modify (HT_PROVINCE_NAME invisible);
alter table HID_PERSON modify (HT_DISTRICT_NAME invisible);
alter table HID_PERSON modify (HT_COMMUNE_NAME invisible);
alter table HID_PERSON modify (HT_ADDRESS invisible);
alter table HID_PERSON modify (VIR_HT_ADDRESS invisible);
alter table HID_PERSON modify (BORN_PROVINCE_CODE invisible);
alter table HID_PERSON modify (BORN_PROVINCE_NAME invisible);
alter table HID_PERSON modify (BORN_DISTRICT_NAME invisible);
alter table HID_PERSON modify (BORN_COMMUNE_NAME invisible);
alter table HID_PERSON modify (BORN_ADDRESS invisible);
alter table HID_PERSON modify (VIR_BORN_ADDRESS invisible);
alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (DISTRICT_NAME visible);
alter table HID_PERSON modify (COMMUNE_NAME visible);
alter table HID_PERSON modify (ADDRESS visible);
alter table HID_PERSON modify (VIR_ADDRESS visible);
alter table HID_PERSON modify (HT_PROVINCE_NAME visible);
alter table HID_PERSON modify (HT_DISTRICT_NAME visible);
alter table HID_PERSON modify (HT_COMMUNE_NAME visible);
alter table HID_PERSON modify (HT_ADDRESS visible);
alter table HID_PERSON modify (VIR_HT_ADDRESS visible);
alter table HID_PERSON modify (BORN_PROVINCE_CODE visible);
alter table HID_PERSON modify (BORN_PROVINCE_NAME visible);
alter table HID_PERSON modify (BORN_DISTRICT_NAME visible);
alter table HID_PERSON modify (BORN_COMMUNE_NAME visible);
alter table HID_PERSON modify (BORN_ADDRESS visible);
alter table HID_PERSON modify (VIR_BORN_ADDRESS visible);

CREATE TABLE HID_CITIZEN 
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
, CITIZEN_CODE VARCHAR2(10) NOT NULL 
, CITIZEN_NAME VARCHAR2(100) NOT NULL 
, DOB NUMBER(14, 0) NOT NULL 
, IS_HAS_NOT_DAY_DOB NUMBER(2, 0) 
, GENDER_ID NUMBER(19, 0) NOT NULL 
, BHYT_NUMBER VARCHAR2(15 BYTE) 
, CMND_NUMBER VARCHAR2(9 BYTE) 
, CMND_DATE NUMBER(14, 0) 
, CMND_PLACE VARCHAR2(100 BYTE) 
, CCCD_NUMBER VARCHAR2(12 BYTE) 
, CCCD_DATE NUMBER(14, 0) 
, CCCD_PLACE VARCHAR2(100 BYTE) 
, MOBILE VARCHAR2(12 BYTE) 
, PHONE VARCHAR2(12 BYTE) 
, NATIONAL_NAME VARCHAR2(100 BYTE) 
, RELIGION_NAME VARCHAR2(100 BYTE) 
, HOUSEHOLD_CODE VARCHAR2(10 BYTE) 
, HOUSEHOLD_RELATION_NAME VARCHAR2(100 BYTE) 
, HOH_NAME VARCHAR2(100 BYTE) 
, PROVINCE_NAME VARCHAR2(100 BYTE) 
, DISTRICT_NAME VARCHAR2(100 BYTE) 
, COMMUNE_NAME VARCHAR2(100 BYTE) 
, ADDRESS VARCHAR2(200 BYTE) 
, BORN_PROVINCE_CODE VARCHAR2(3 BYTE) 
, BORN_PROVINCE_NAME VARCHAR2(100 BYTE) 
, BORN_DISTRICT_NAME VARCHAR2(100 BYTE) 
, BORN_COMMUNE_NAME VARCHAR2(100 BYTE) 
, BORN_ADDRESS VARCHAR2(200 BYTE) 
, CONSTRAINT HID_CITIZEN_PK PRIMARY KEY 
  (
    ID 
  )
  ENABLE 
);

COMMENT ON COLUMN HID_CITIZEN.IS_HAS_NOT_DAY_DOB IS '1-Khong co ngay,thang sinh';

COMMENT ON COLUMN HID_CITIZEN.MOBILE IS '840123456789';

COMMENT ON COLUMN HID_CITIZEN.PHONE IS 'So co dinh';

COMMENT ON COLUMN HID_CITIZEN.HOUSEHOLD_CODE IS 'Ho khau';

COMMENT ON COLUMN HID_CITIZEN.HOH_NAME IS 'Ten chu ho ';

COMMENT ON COLUMN HID_CITIZEN.PROVINCE_NAME IS 'Ho khau thuong tru';

COMMENT ON COLUMN HID_CITIZEN.BORN_PROVINCE_CODE IS 'Tinh khai sinh';

COMMENT ON COLUMN HID_CITIZEN.BORN_PROVINCE_NAME IS 'Tinh dang ky khai sinh';

CREATE SEQUENCE HID_CITIZEN_SEQ;

CREATE INDEX HID_CITIZEN_INDEX1 ON HID_CITIZEN (CITIZEN_CODE);

CREATE INDEX HID_CITIZEN_INDEX2 ON HID_CITIZEN (BHYT_NUMBER);

CREATE INDEX HID_CITIZEN_INDEX3 ON HID_CITIZEN (CMND_NUMBER);

CREATE INDEX HID_CITIZEN_INDEX4 ON HID_CITIZEN (CCCD_NUMBER);

ALTER TABLE HID_CITIZEN
ADD CONSTRAINT HID_CITIZEN_FK1 FOREIGN KEY
(
  GENDER_ID 
)
REFERENCES HID_GENDER
(
  ID 
)
ENABLE;

ALTER TABLE HID_CITIZEN 
ADD (PERSON_CODE VARCHAR2(9) );

ALTER TABLE HID_CITIZEN 
DROP COLUMN PERSON_CODE;

ALTER TABLE HID_CITIZEN 
ADD (PERSON_ID NUMBER(19) );

CREATE INDEX HID_CITIZEN_INDEX5 ON HID_CITIZEN (PERSON_ID);

ALTER TABLE HID_CITIZEN
ADD CONSTRAINT HID_CITIZEN_FK2 FOREIGN KEY
(
  PERSON_ID 
)
REFERENCES HID_PERSON
(
  ID 
)
ENABLE;

ALTER TABLE HID_CITIZEN ADD (VIR_ADDRESS AS (DECODE(ADDRESS,NULL,'',ADDRESS || ', ') || DECODE(COMMUNE_NAME,NULL,'',COMMUNE_NAME || ', ') || DECODE(DISTRICT_NAME,NULL,'',DISTRICT_NAME || ', ') || DECODE(PROVINCE_NAME,NULL,'',PROVINCE_NAME)));
ALTER TABLE HID_CITIZEN ADD (VIR_BORN_ADDRESS AS (DECODE(BORN_ADDRESS,NULL,'',BORN_ADDRESS || ', ') || DECODE(BORN_COMMUNE_NAME,NULL,'',BORN_COMMUNE_NAME || ', ') || DECODE(BORN_DISTRICT_NAME,NULL,'',BORN_DISTRICT_NAME || ', ') || DECODE(BORN_PROVINCE_NAME,NULL,'',BORN_PROVINCE_NAME)));

alter table HID_CITIZEN modify (BHYT_NUMBER invisible);
alter table HID_CITIZEN modify (CMND_NUMBER invisible);
alter table HID_CITIZEN modify (CMND_DATE invisible);
alter table HID_CITIZEN modify (CMND_PLACE invisible);
alter table HID_CITIZEN modify (CCCD_NUMBER invisible);
alter table HID_CITIZEN modify (CCCD_DATE invisible);
alter table HID_CITIZEN modify (CCCD_PLACE invisible);
alter table HID_CITIZEN modify (MOBILE invisible);
alter table HID_CITIZEN modify (PHONE invisible);
alter table HID_CITIZEN modify (NATIONAL_NAME invisible);
alter table HID_CITIZEN modify (RELIGION_NAME invisible);
alter table HID_CITIZEN modify (HOUSEHOLD_CODE invisible);
alter table HID_CITIZEN modify (HOUSEHOLD_RELATION_NAME invisible);
alter table HID_CITIZEN modify (HOH_NAME invisible);
alter table HID_CITIZEN modify (PROVINCE_NAME invisible);
alter table HID_CITIZEN modify (DISTRICT_NAME invisible);
alter table HID_CITIZEN modify (COMMUNE_NAME invisible);
alter table HID_CITIZEN modify (ADDRESS invisible);
alter table HID_CITIZEN modify (BORN_PROVINCE_CODE invisible);
alter table HID_CITIZEN modify (BORN_PROVINCE_NAME invisible);
alter table HID_CITIZEN modify (BORN_DISTRICT_NAME invisible);
alter table HID_CITIZEN modify (BORN_COMMUNE_NAME invisible);
alter table HID_CITIZEN modify (BORN_ADDRESS invisible);
alter table HID_CITIZEN modify (VIR_BORN_ADDRESS invisible);
alter table HID_CITIZEN modify (VIR_ADDRESS invisible);


alter table HID_CITIZEN modify (BHYT_NUMBER visible);
alter table HID_CITIZEN modify (CMND_NUMBER visible);
alter table HID_CITIZEN modify (CMND_DATE visible);
alter table HID_CITIZEN modify (CMND_PLACE visible);
alter table HID_CITIZEN modify (CCCD_NUMBER visible);
alter table HID_CITIZEN modify (CCCD_DATE visible);
alter table HID_CITIZEN modify (CCCD_PLACE visible);
alter table HID_CITIZEN modify (MOBILE visible);
alter table HID_CITIZEN modify (PHONE visible);
alter table HID_CITIZEN modify (NATIONAL_NAME visible);
alter table HID_CITIZEN modify (RELIGION_NAME visible);
alter table HID_CITIZEN modify (HOUSEHOLD_CODE visible);
alter table HID_CITIZEN modify (HOUSEHOLD_RELATION_NAME visible);
alter table HID_CITIZEN modify (HOH_NAME visible);
alter table HID_CITIZEN modify (PROVINCE_NAME visible);
alter table HID_CITIZEN modify (DISTRICT_NAME visible);
alter table HID_CITIZEN modify (COMMUNE_NAME visible);
alter table HID_CITIZEN modify (ADDRESS visible);
alter table HID_CITIZEN modify (VIR_ADDRESS visible);
alter table HID_CITIZEN modify (BORN_PROVINCE_CODE visible);
alter table HID_CITIZEN modify (BORN_PROVINCE_NAME visible);
alter table HID_CITIZEN modify (BORN_DISTRICT_NAME visible);
alter table HID_CITIZEN modify (BORN_COMMUNE_NAME visible);
alter table HID_CITIZEN modify (BORN_ADDRESS visible);
alter table HID_CITIZEN modify (VIR_BORN_ADDRESS visible);

ALTER TABLE "HID_RS"."HID_CITIZEN" ADD CONSTRAINT "HID_CITIZEN_CHK1" CHECK (LENGTH(CMND_NUMBER) = 9) ENABLE;
ALTER TABLE "HID_RS"."HID_CITIZEN" ADD CONSTRAINT "HID_CITIZEN_CHK2" CHECK (LENGTH(CCCD_NUMBER) = 12) ENABLE;
ALTER TABLE "HID_RS"."HID_CITIZEN" ADD CONSTRAINT "HID_CITIZEN_CHK3" CHECK (LENGTH(BHYT_NUMBER) = 15) ENABLE;
ALTER TABLE "HID_RS"."HID_CITIZEN" ADD CONSTRAINT "HID_CITIZEN_CHK4" CHECK (LENGTH(DOB) = 14) ENABLE;
ALTER TABLE "HID_RS"."HID_CITIZEN" ADD CONSTRAINT "HID_CITIZEN_CHK5" CHECK (LENGTH(CMND_DATE) = 14) ENABLE;
ALTER TABLE "HID_RS"."HID_CITIZEN" ADD CONSTRAINT "HID_CITIZEN_CHK6" CHECK (LENGTH(CCCD_DATE) = 14) ENABLE;

ALTER TABLE HID_PERSON  
MODIFY (BRANCH_NAME VARCHAR2(500 BYTE) );

ALTER TABLE HID_PERSON  
MODIFY (BRANCH_NAME NOT NULL);
