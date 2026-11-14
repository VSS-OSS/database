ALTER TABLE HID_PERSON 
ADD (CARD_CODE VARCHAR2(16) );

ALTER TABLE HID_PERSON 
ADD (MOTHER_CODE VARCHAR2(12) );

ALTER TABLE HID_PERSON 
ADD (FATHER_CODE VARCHAR2(12) );

alter table HID_PERSON modify (MOTHER_NAME invisible);
alter table HID_PERSON modify (FATHER_NAME invisible);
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
alter table HID_PERSON modify (CARD_CODE invisible);
alter table HID_PERSON modify (MOTHER_CODE invisible);
alter table HID_PERSON modify (FATHER_CODE invisible);

alter table HID_PERSON modify (MOTHER_CODE visible);
alter table HID_PERSON modify (MOTHER_NAME visible);
alter table HID_PERSON modify (FATHER_CODE visible);
alter table HID_PERSON modify (FATHER_NAME visible);
alter table HID_PERSON modify (CARD_CODE visible);
alter table HID_PERSON modify (EMAIL visible);
alter table HID_PERSON modify (MOBILE visible);
alter table HID_PERSON modify (PHONE visible);
alter table HID_PERSON modify (NATIONAL_NAME visible);
alter table HID_PERSON modify (ETHNIC_NAME visible);
alter table HID_PERSON modify (RELIGION_NAME visible);
alter table HID_PERSON modify (HOUSEHOLD_CODE visible);
alter table HID_PERSON modify (PROVINCE_NAME visible);
alter table HID_PERSON modify (HOUSEHOLD_RELATION_NAME visible);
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
ADD CONSTRAINT HID_PERSON_FK2 FOREIGN KEY
(
  MOTHER_CODE 
)
REFERENCES HID_PERSON
(
  PERSON_CODE 
)
ENABLE;

ALTER TABLE HID_PERSON
ADD CONSTRAINT HID_PERSON_FK3 FOREIGN KEY
(
  FATHER_CODE 
)
REFERENCES HID_PERSON
(
  PERSON_CODE 
)
ENABLE;

ALTER TABLE HID_PERSON  
MODIFY (PERSON_CODE VARCHAR2(9 BYTE) );

CREATE SEQUENCE HID_PERSON_SEQ_3;

alter table "HID_RS"."HID_PERSON" drop constraint "HID_PERSON_CHK11";
alter table "HID_RS"."HID_PERSON" drop constraint "HID_PERSON_CHK12";

drop table "HID_RS"."HID_ORDINAL";

ALTER TABLE HID_PERSON  
MODIFY (BORN_PROVINCE_CODE NULL);

