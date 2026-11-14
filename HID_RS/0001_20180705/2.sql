CREATE TABLE HID_PERSON 
(
  ID NUMBER(19) NOT NULL 
, CREATE_TIME NUMBER(14) 
, MODIFY_TIME NUMBER(14) 
, CREATOR VARCHAR2(50) 
, MODIFIER VARCHAR2(50) 
, APP_CREATOR VARCHAR2(50) 
, APP_MODIFIER VARCHAR2(50) 
, IS_ACTIVE NUMBER(2) 
, IS_DELETE NUMBER(2) 
, GROUP_CODE VARCHAR2(50) 
, PERSON_CODE VARCHAR2(10) NOT NULL 
, FIRST_NAME VARCHAR2(30) 
, LAST_NAME VARCHAR2(70) 
, NICK_NAME VARCHAR2(30) 
, DOB NUMBER(14) NOT NULL 
, IS_HAS_NOT_DAY_DOB NUMBER(2) 
, GENDER_ID NUMBER(19) NOT NULL 
, CAREER_ID NUMBER(19) 
, BORN_PROVINCE_NAME VARCHAR2(100) 
, NATIONAL_NAME VARCHAR2(100) 
, ETHNIC_NAME VARCHAR2(100) 
, RELIGION_NAME VARCHAR2(100) 
, PROVINCE_NAME VARCHAR2(100) 
, DISTRICT_NAME VARCHAR2(100) 
, COMMUNE_NAME VARCHAR2(100) 
, ADDRESS VARCHAR2(200) 
, CMND_CCCD_NUMBER VARCHAR2(12) 
, CMND_CCCD_DATE NUMBER(14) 
, CMND_CCCD_PLACE VARCHAR2(100) 
, BHYT_NUMBER VARCHAR2(15) 
, EMAIL VARCHAR2(100) 
, MOBILE VARCHAR2(12) 
, PHONE VARCHAR2(12) 
, HT_PROVINCE_NAME VARCHAR2(100) 
, HT_DISTRICT_NAME VARCHAR2(100) 
, HT_COMMUNE_NAME VARCHAR2(100) 
, HT_ADDRESS VARCHAR2(200) 
, CONSTRAINT HID_PERSON_PK PRIMARY KEY 
  (
    ID 
  )
  ENABLE 
);

ALTER TABLE HID_PERSON
ADD CONSTRAINT HID_PERSON_UK1 UNIQUE 
(
  PERSON_CODE 
)
ENABLE;

COMMENT ON COLUMN HID_PERSON.NICK_NAME IS 'Ten thuong goi';

COMMENT ON COLUMN HID_PERSON.IS_HAS_NOT_DAY_DOB IS '1-Khong co ngay,thang sinh';

COMMENT ON COLUMN HID_PERSON.BORN_PROVINCE_NAME IS 'Tinh dang ky khai sinh';

COMMENT ON COLUMN HID_PERSON.PROVINCE_NAME IS 'Dia chi thuong tru';

COMMENT ON COLUMN HID_PERSON.CMND_CCCD_NUMBER IS '9-CMND;12-CCCD';

COMMENT ON COLUMN HID_PERSON.MOBILE IS '840123456789';

COMMENT ON COLUMN HID_PERSON.PHONE IS 'So co dinh';

CREATE TABLE HID_GENDER 
(
  ID NUMBER(19) NOT NULL 
, CREATE_TIME NUMBER(14, 0) 
, MODIFY_TIME NUMBER(14, 0) 
, CREATOR VARCHAR2(50 BYTE) 
, MODIFIER VARCHAR2(50 BYTE) 
, APP_CREATOR VARCHAR2(50 BYTE) 
, APP_MODIFIER VARCHAR2(50 BYTE) 
, IS_ACTIVE NUMBER(2, 0) 
, IS_DELETE NUMBER(2, 0) 
, GROUP_CODE VARCHAR2(50 BYTE) 
, GENDER_CODE VARCHAR2(2) NOT NULL 
, GENDER_NAME VARCHAR2(100) NOT NULL 
, CONSTRAINT HID_GENDER_PK PRIMARY KEY 
  (
    ID 
  )
  ENABLE 
);

ALTER TABLE HID_GENDER
ADD CONSTRAINT HID_GENDER_UK1 UNIQUE 
(
  GENDER_CODE 
)
ENABLE;

ALTER TABLE HID_PERSON 
ADD (CCCD_NUMBER VARCHAR2(12 BYTE) );

ALTER TABLE HID_PERSON 
ADD (CCCD_DATE NUMBER(14, 0) );

ALTER TABLE HID_PERSON 
ADD (CCCD_PLACE VARCHAR2(100 BYTE) );

ALTER TABLE HID_PERSON RENAME COLUMN CMND_CCCD_NUMBER TO CMND_NUMBER;

ALTER TABLE HID_PERSON RENAME COLUMN CMND_CCCD_DATE TO CMND_DATE;

ALTER TABLE HID_PERSON RENAME COLUMN CMND_CCCD_PLACE TO CMND_PLACE;

ALTER TABLE HID_PERSON  
MODIFY (CMND_NUMBER VARCHAR2(9 BYTE) );

COMMENT ON COLUMN HID_PERSON.CMND_NUMBER IS '';

ALTER TABLE HID_PERSON 
ADD (NCSC_NAME VARCHAR2(100) );

ALTER TABLE HID_PERSON 
ADD (NCSC_RELATION VARCHAR2(50) );

ALTER TABLE HID_PERSON 
ADD (MOTHER_NAME VARCHAR2(100) );

ALTER TABLE HID_PERSON 
ADD (FATHER_NAME VARCHAR2(100) );

COMMENT ON COLUMN HID_PERSON.NCSC_NAME IS 'Nguoi cham soc chinh';

alter table HID_PERSON modify (BORN_PROVINCE_NAME invisible);
alter table HID_PERSON modify (NATIONAL_NAME invisible);
alter table HID_PERSON modify (ETHNIC_NAME invisible);
alter table HID_PERSON modify (RELIGION_NAME invisible);
alter table HID_PERSON modify (PROVINCE_NAME invisible);
alter table HID_PERSON modify (DISTRICT_NAME invisible);
alter table HID_PERSON modify (COMMUNE_NAME invisible);
alter table HID_PERSON modify (ADDRESS invisible);
alter table HID_PERSON modify (CMND_NUMBER invisible);
alter table HID_PERSON modify (CMND_DATE invisible);
alter table HID_PERSON modify (CMND_PLACE invisible);
alter table HID_PERSON modify (BHYT_NUMBER invisible);
alter table HID_PERSON modify (EMAIL invisible);
alter table HID_PERSON modify (MOBILE invisible);
alter table HID_PERSON modify (PHONE invisible);
alter table HID_PERSON modify (HT_PROVINCE_NAME invisible);
alter table HID_PERSON modify (HT_DISTRICT_NAME invisible);
alter table HID_PERSON modify (HT_COMMUNE_NAME invisible);
alter table HID_PERSON modify (HT_ADDRESS invisible);
alter table HID_PERSON modify (CCCD_NUMBER invisible);
alter table HID_PERSON modify (CCCD_DATE invisible);
alter table HID_PERSON modify (CCCD_PLACE invisible);
alter table HID_PERSON modify (NCSC_NAME invisible);
alter table HID_PERSON modify (NCSC_RELATION invisible);
alter table HID_PERSON modify (MOTHER_NAME invisible);
alter table HID_PERSON modify (FATHER_NAME invisible);

alter table HID_PERSON modify (BORN_PROVINCE_NAME visible);
alter table HID_PERSON modify (BHYT_NUMBER visible);
alter table HID_PERSON modify (CMND_NUMBER visible);
alter table HID_PERSON modify (CMND_DATE visible);
alter table HID_PERSON modify (CMND_PLACE visible);
alter table HID_PERSON modify (CCCD_NUMBER visible);
alter table HID_PERSON modify (CCCD_DATE visible);
alter table HID_PERSON modify (CCCD_PLACE visible);
alter table HID_PERSON modify (NCSC_NAME visible);
alter table HID_PERSON modify (NCSC_RELATION visible);
alter table HID_PERSON modify (MOTHER_NAME visible);
alter table HID_PERSON modify (FATHER_NAME visible);
alter table HID_PERSON modify (EMAIL visible);
alter table HID_PERSON modify (MOBILE visible);
alter table HID_PERSON modify (PHONE visible);
alter table HID_PERSON modify (NATIONAL_NAME visible);
alter table HID_PERSON modify (ETHNIC_NAME visible);
alter table HID_PERSON modify (RELIGION_NAME visible);
alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (DISTRICT_NAME visible);
alter table HID_PERSON modify (COMMUNE_NAME visible);
alter table HID_PERSON modify (ADDRESS visible);
alter table HID_PERSON modify (HT_PROVINCE_NAME visible);
alter table HID_PERSON modify (HT_DISTRICT_NAME visible);
alter table HID_PERSON modify (HT_COMMUNE_NAME visible);
alter table HID_PERSON modify (HT_ADDRESS visible);

COMMENT ON COLUMN HID_PERSON.PROVINCE_NAME IS 'Ho khau thuong tru';

COMMENT ON COLUMN HID_PERSON.HT_PROVINCE_NAME IS 'Dia chi hien tai';

ALTER TABLE HID_PERSON RENAME COLUMN CAREER_ID TO CAREER_NAME;

ALTER TABLE HID_PERSON  
MODIFY (CAREER_NAME VARCHAR(100) );

ALTER TABLE HID_PERSON ADD (VIR_ADDRESS AS (DECODE(ADDRESS,NULL,'',ADDRESS || ', ') || DECODE(COMMUNE_NAME,NULL,'',COMMUNE_NAME || ', ') || DECODE(DISTRICT_NAME,NULL,'',DISTRICT_NAME || ', ') || DECODE(PROVINCE_NAME,NULL,'',PROVINCE_NAME)));
ALTER TABLE HID_PERSON ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));
ALTER TABLE HID_PERSON ADD (VIR_HT_ADDRESS AS (DECODE(HT_ADDRESS,NULL,'',HT_ADDRESS || ', ') || DECODE(HT_COMMUNE_NAME,NULL,'',HT_COMMUNE_NAME || ', ') || DECODE(HT_DISTRICT_NAME,NULL,'',HT_DISTRICT_NAME || ', ') || DECODE(HT_PROVINCE_NAME,NULL,'',HT_PROVINCE_NAME)));

ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK1" CHECK (LENGTH(CMND_NUMBER) = 9) ENABLE;
ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK2" CHECK (LENGTH(CCCD_NUMBER) = 12) ENABLE;
ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK3" CHECK (LENGTH(BHYT_NUMBER) = 15) ENABLE;

ALTER TABLE HID_PERSON
ADD CONSTRAINT HID_PERSON_FK1 FOREIGN KEY
(
  GENDER_ID 
)
REFERENCES HID_GENDER
(
  ID 
)
ENABLE;

ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK4" CHECK (CASE WHEN FIRST_NAME IS NULL THEN NCSC_NAME ELSE '0' END IS NOT NULL) ENABLE;
ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK5" CHECK (CASE WHEN FIRST_NAME IS NULL THEN NCSC_RELATION ELSE '0' END IS NOT NULL) ENABLE;
ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK6" CHECK (CASE WHEN FIRST_NAME IS NULL THEN BORN_PROVINCE_NAME ELSE '0' END IS NOT NULL) ENABLE;

ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK7" CHECK (LENGTH(DOB) = 14) ENABLE;
ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK8" CHECK (LENGTH(CMND_DATE) = 14) ENABLE;
ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK9" CHECK (LENGTH(CCCD_DATE) = 14) ENABLE;

ALTER TABLE HID_PERSON 
ADD (NCSC_CMND_NUMBER VARCHAR2(9) );

ALTER TABLE HID_PERSON 
ADD (NCSC_ADDRESS VARCHAR2(200) );

ALTER TABLE HID_PERSON 
ADD (NCSC_MOBILE VARCHAR2(12) );

ALTER TABLE HID_PERSON 
ADD (NSCS_PHONE VARCHAR2(12) );

alter table HID_PERSON modify (MOTHER_NAME invisible);
alter table HID_PERSON modify (FATHER_NAME invisible);
alter table HID_PERSON modify (EMAIL invisible);
alter table HID_PERSON modify (MOBILE invisible);
alter table HID_PERSON modify (PHONE invisible);
alter table HID_PERSON modify (NATIONAL_NAME invisible);
alter table HID_PERSON modify (ETHNIC_NAME invisible);
alter table HID_PERSON modify (RELIGION_NAME invisible);
alter table HID_PERSON modify (PROVINCE_NAME invisible);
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
alter table HID_PERSON modify (MOTHER_NAME visible);
alter table HID_PERSON modify (FATHER_NAME visible);
alter table HID_PERSON modify (EMAIL visible);
alter table HID_PERSON modify (MOBILE visible);
alter table HID_PERSON modify (PHONE visible);
alter table HID_PERSON modify (NATIONAL_NAME visible);
alter table HID_PERSON modify (ETHNIC_NAME visible);
alter table HID_PERSON modify (RELIGION_NAME visible);
alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (DISTRICT_NAME visible);
alter table HID_PERSON modify (COMMUNE_NAME visible);
alter table HID_PERSON modify (ADDRESS visible);
alter table HID_PERSON modify (HT_PROVINCE_NAME visible);
alter table HID_PERSON modify (HT_DISTRICT_NAME visible);
alter table HID_PERSON modify (HT_COMMUNE_NAME visible);
alter table HID_PERSON modify (HT_ADDRESS visible);
alter table HID_PERSON modify (VIR_ADDRESS visible);
alter table HID_PERSON modify (VIR_PERSON_NAME visible);
alter table HID_PERSON modify (VIR_HT_ADDRESS visible);

ALTER TABLE HID_PERSON 
ADD (NCSC_CCCD_NUMBER VARCHAR2(12) );

alter table HID_PERSON modify (NCSC_ADDRESS invisible);
alter table HID_PERSON modify (NCSC_MOBILE invisible);
alter table HID_PERSON modify (NSCS_PHONE invisible);
alter table HID_PERSON modify (MOTHER_NAME invisible);
alter table HID_PERSON modify (FATHER_NAME invisible);
alter table HID_PERSON modify (EMAIL invisible);
alter table HID_PERSON modify (MOBILE invisible);
alter table HID_PERSON modify (PHONE invisible);
alter table HID_PERSON modify (NATIONAL_NAME invisible);
alter table HID_PERSON modify (ETHNIC_NAME invisible);
alter table HID_PERSON modify (RELIGION_NAME invisible);
alter table HID_PERSON modify (PROVINCE_NAME invisible);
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
alter table HID_PERSON modify (NCSC_ADDRESS visible);
alter table HID_PERSON modify (NCSC_MOBILE visible);
alter table HID_PERSON modify (NSCS_PHONE visible);
alter table HID_PERSON modify (MOTHER_NAME visible);
alter table HID_PERSON modify (FATHER_NAME visible);
alter table HID_PERSON modify (EMAIL visible);
alter table HID_PERSON modify (MOBILE visible);
alter table HID_PERSON modify (PHONE visible);
alter table HID_PERSON modify (NATIONAL_NAME visible);
alter table HID_PERSON modify (ETHNIC_NAME visible);
alter table HID_PERSON modify (RELIGION_NAME visible);
alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (DISTRICT_NAME visible);
alter table HID_PERSON modify (COMMUNE_NAME visible);
alter table HID_PERSON modify (ADDRESS visible);
alter table HID_PERSON modify (HT_PROVINCE_NAME visible);
alter table HID_PERSON modify (HT_DISTRICT_NAME visible);
alter table HID_PERSON modify (HT_COMMUNE_NAME visible);
alter table HID_PERSON modify (HT_ADDRESS visible);
alter table HID_PERSON modify (VIR_ADDRESS visible);
alter table HID_PERSON modify (VIR_PERSON_NAME visible);
alter table HID_PERSON modify (VIR_HT_ADDRESS visible);

ALTER TABLE HID_PERSON 
DROP COLUMN NCSC_CMND_NUMBER;

ALTER TABLE HID_PERSON RENAME COLUMN NCSC_CCCD_NUMBER TO NCSC_CMND_CCCD_NUMBER;

ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK10" CHECK (CASE WHEN FIRST_NAME IS NULL THEN NCSC_CMND_CCCD_NUMBER ELSE '0' END IS NOT NULL) ENABLE;

ALTER TABLE HID_PERSON 
ADD (HOUSEHOLD_CODE VARCHAR2(9) );

ALTER TABLE HID_PERSON 
ADD (HOUSEHOLD_RELATION_ID NUMBER(19) );

COMMENT ON COLUMN HID_PERSON.HOUSEHOLD_CODE IS 'Ho khau';

COMMENT ON COLUMN HID_PERSON.HOUSEHOLD_RELATION_ID IS 'Quan he voi chu ho';

CREATE TABLE HID_HOUSEHOLD_RELATION 
(
  ID NUMBER(19) NOT NULL 
, CREATE_TIME NUMBER(14, 0) 
, MODIFY_TIME NUMBER(14, 0) 
, CREATOR VARCHAR2(50 BYTE) 
, MODIFIER VARCHAR2(50 BYTE) 
, APP_CREATOR VARCHAR2(50 BYTE) 
, APP_MODIFIER VARCHAR2(50 BYTE) 
, IS_ACTIVE NUMBER(2, 0) 
, IS_DELETE NUMBER(2, 0) 
, GROUP_CODE VARCHAR2(50 BYTE) 
, HOUSEHOLD_RELATION_CODE VARCHAR2(2 BYTE) NOT NULL 
, HOUSEHOLD_RELATION_NAME VARCHAR2(100 BYTE) NOT NULL 
, CONSTRAINT HID_HOUSEHOLD_RELATION_PK PRIMARY KEY 
  (
    ID 
  )
  ENABLE 
);

ALTER TABLE HID_HOUSEHOLD_RELATION
ADD CONSTRAINT HID_HOUSEHOLD_RELATION_UK1 UNIQUE 
(
  HOUSEHOLD_RELATION_CODE 
)
ENABLE;

ALTER TABLE HID_PERSON  
MODIFY (IS_ACTIVE DEFAULT 1 );

ALTER TABLE HID_PERSON  
MODIFY (IS_DELETE DEFAULT 0 );

ALTER TABLE HID_GENDER  
MODIFY (IS_ACTIVE DEFAULT 1 );

ALTER TABLE HID_GENDER  
MODIFY (IS_DELETE DEFAULT 0 );

ALTER TABLE HID_HOUSEHOLD_RELATION  
MODIFY (IS_ACTIVE DEFAULT 1 );

ALTER TABLE HID_HOUSEHOLD_RELATION  
MODIFY (IS_DELETE DEFAULT 0 );

CREATE SEQUENCE HID_GENDER_SEQ;
CREATE SEQUENCE HID_HOUSEHOLD_RELATION_SEQ;
CREATE SEQUENCE HID_PERSON_SEQ;

CREATE INDEX HID_PERSON_INDEX1 ON HID_PERSON (HOUSEHOLD_RELATION_ID);

ALTER TABLE HID_PERSON
ADD CONSTRAINT HID_PERSON_FK2 FOREIGN KEY
(
  HOUSEHOLD_RELATION_ID 
)
REFERENCES HID_HOUSEHOLD_RELATION
(
  ID 
)
ENABLE;

alter table HID_PERSON modify (PROVINCE_NAME invisible);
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
alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (DISTRICT_NAME visible);
alter table HID_PERSON modify (COMMUNE_NAME visible);
alter table HID_PERSON modify (ADDRESS visible);
alter table HID_PERSON modify (HT_PROVINCE_NAME visible);
alter table HID_PERSON modify (HT_DISTRICT_NAME visible);
alter table HID_PERSON modify (HT_COMMUNE_NAME visible);
alter table HID_PERSON modify (HT_ADDRESS visible);
alter table HID_PERSON modify (VIR_ADDRESS visible);
alter table HID_PERSON modify (VIR_PERSON_NAME visible);
alter table HID_PERSON modify (VIR_HT_ADDRESS visible);

CREATE TABLE HID_ORDINAL 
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
, BASE VARCHAR2(6) NOT NULL 
, COUNT NUMBER(19) NOT NULL 
, CONSTRAINT HID_ORDINAL_PK PRIMARY KEY 
  (
    ID 
  )
  ENABLE 
);

CREATE SEQUENCE HID_ORDINAL_SEQ;

ALTER TABLE HID_PERSON 
ADD (BORN_PROVINCE_CODE VARCHAR2(3) );

COMMENT ON COLUMN HID_PERSON.BORN_PROVINCE_CODE IS 'Tinh khai sinh';

alter table HID_PERSON modify (BORN_PROVINCE_NAME invisible);
alter table HID_PERSON modify (BHYT_NUMBER invisible);
alter table HID_PERSON modify (CMND_NUMBER invisible);
alter table HID_PERSON modify (CMND_DATE invisible);
alter table HID_PERSON modify (CMND_PLACE invisible);
alter table HID_PERSON modify (CCCD_NUMBER invisible);
alter table HID_PERSON modify (CCCD_DATE invisible);
alter table HID_PERSON modify (CCCD_PLACE invisible);
alter table HID_PERSON modify (NCSC_NAME invisible);
alter table HID_PERSON modify (NCSC_RELATION invisible);
alter table HID_PERSON modify (NCSC_CMND_CCCD_NUMBER invisible);
alter table HID_PERSON modify (NCSC_ADDRESS invisible);
alter table HID_PERSON modify (NCSC_MOBILE invisible);
alter table HID_PERSON modify (NSCS_PHONE invisible);
alter table HID_PERSON modify (MOTHER_NAME invisible);
alter table HID_PERSON modify (FATHER_NAME invisible);
alter table HID_PERSON modify (EMAIL invisible);
alter table HID_PERSON modify (MOBILE invisible);
alter table HID_PERSON modify (PHONE invisible);
alter table HID_PERSON modify (NATIONAL_NAME invisible);
alter table HID_PERSON modify (ETHNIC_NAME invisible);
alter table HID_PERSON modify (RELIGION_NAME invisible);
alter table HID_PERSON modify (HOUSEHOLD_CODE invisible);
alter table HID_PERSON modify (HOUSEHOLD_RELATION_ID invisible);
alter table HID_PERSON modify (PROVINCE_NAME invisible);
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

alter table HID_PERSON modify (BORN_PROVINCE_NAME visible);
alter table HID_PERSON modify (BHYT_NUMBER visible);
alter table HID_PERSON modify (CMND_NUMBER visible);
alter table HID_PERSON modify (CMND_DATE visible);
alter table HID_PERSON modify (CMND_PLACE visible);
alter table HID_PERSON modify (CCCD_NUMBER visible);
alter table HID_PERSON modify (CCCD_DATE visible);
alter table HID_PERSON modify (CCCD_PLACE visible);
alter table HID_PERSON modify (NCSC_NAME visible);
alter table HID_PERSON modify (NCSC_RELATION visible);
alter table HID_PERSON modify (NCSC_CMND_CCCD_NUMBER visible);
alter table HID_PERSON modify (NCSC_ADDRESS visible);
alter table HID_PERSON modify (NCSC_MOBILE visible);
alter table HID_PERSON modify (NSCS_PHONE visible);
alter table HID_PERSON modify (MOTHER_NAME visible);
alter table HID_PERSON modify (FATHER_NAME visible);
alter table HID_PERSON modify (EMAIL visible);
alter table HID_PERSON modify (MOBILE visible);
alter table HID_PERSON modify (PHONE visible);
alter table HID_PERSON modify (NATIONAL_NAME visible);
alter table HID_PERSON modify (ETHNIC_NAME visible);
alter table HID_PERSON modify (RELIGION_NAME visible);
alter table HID_PERSON modify (HOUSEHOLD_CODE visible);
alter table HID_PERSON modify (HOUSEHOLD_RELATION_ID visible);
alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (DISTRICT_NAME visible);
alter table HID_PERSON modify (COMMUNE_NAME visible);
alter table HID_PERSON modify (ADDRESS visible);
alter table HID_PERSON modify (HT_PROVINCE_NAME visible);
alter table HID_PERSON modify (HT_DISTRICT_NAME visible);
alter table HID_PERSON modify (HT_COMMUNE_NAME visible);
alter table HID_PERSON modify (HT_ADDRESS visible);
alter table HID_PERSON modify (VIR_ADDRESS visible);
alter table HID_PERSON modify (VIR_PERSON_NAME visible);
alter table HID_PERSON modify (VIR_HT_ADDRESS visible);

ALTER TABLE HID_PERSON  
MODIFY (BORN_PROVINCE_CODE NOT NULL);

ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK11" CHECK (LENGTH(BORN_PROVINCE_CODE) = 3) ENABLE;

ALTER TABLE "HID_RS"."HID_PERSON" ADD CONSTRAINT "HID_PERSON_CHK12" CHECK (LENGTH(PERSON_CODE) = 12) ENABLE;

ALTER TABLE HID_PERSON  
MODIFY (PERSON_CODE VARCHAR2(12 BYTE) );

