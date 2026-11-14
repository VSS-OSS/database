--chạy tay, lưu ý nếu có lỗi

ALTER TABLE HID_PERSON 
ADD (BLOOD_ABO_CODE VARCHAR2(2) );

ALTER TABLE HID_PERSON 
ADD (BLOOD_RH_CODE VARCHAR2(3) );


ALTER TABLE HID_PERSON 
DROP CONSTRAINT HID_PERSON_FK2;

ALTER TABLE HID_PERSON 
DROP COLUMN HOUSEHOLD_RELATION_ID;

DROP INDEX HID_PERSON_INDEX1; --lỗi không sao (do drop cột HOUSEHOLD_RELATION_ID trước đó rồi)


ALTER TABLE HID_PERSON 
ADD (HOUSEHOLD_RELATION_NAME VARCHAR2(100) );


--đến đoạn này mà ok thì chạy hàng loạt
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
alter table HID_PERSON modify (HOUSEHOLD_RELATION_NAME invisible);

alter table HID_PERSON modify (CAREER_NAME visible);
alter table HID_PERSON modify (BORN_PROVINCE_CODE visible);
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

ALTER TABLE HID_PERSON RENAME COLUMN NCSC_NAME TO RELATIVE_NAME;

ALTER TABLE HID_PERSON RENAME COLUMN NCSC_RELATION TO RELATIVE_TYPE;

ALTER TABLE HID_PERSON RENAME COLUMN NCSC_CMND_CCCD_NUMBER TO RELATIVE_CMND_NUMBER;

ALTER TABLE HID_PERSON RENAME COLUMN NCSC_ADDRESS TO RELATIVE_ADDRESS;

ALTER TABLE HID_PERSON RENAME COLUMN NCSC_MOBILE TO RELATIVE_MOBILE;

ALTER TABLE HID_PERSON RENAME COLUMN NSCS_PHONE TO RELATIVE_PHONE;

COMMENT ON COLUMN HID_PERSON.RELATIVE_CMND_NUMBER IS 'Luu cmnd/cccd';

