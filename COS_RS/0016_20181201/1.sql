ALTER TABLE COS_PEOPLE 
ADD (BRANCH_CODE VARCHAR2(6 BYTE) );

ALTER TABLE COS_PEOPLE 
ADD (BRANCH_NAME VARCHAR2(100 BYTE) );

COMMENT ON COLUMN COS_PEOPLE.BRANCH_CODE IS 'To chuc tao ra du lieu';

alter table COS_PEOPLE modify (DOB invisible);
alter table COS_PEOPLE modify (GENDER_ID invisible);
alter table COS_PEOPLE modify (PHONE invisible);
alter table COS_PEOPLE modify (EMAIL invisible);
alter table COS_PEOPLE modify (CMND_NUMBER invisible);
alter table COS_PEOPLE modify (CMND_DATE invisible);
alter table COS_PEOPLE modify (CMND_PLACE invisible);
alter table COS_PEOPLE modify (LOGINNAME invisible);
alter table COS_PEOPLE modify (NATIONAL_NAME invisible);
alter table COS_PEOPLE modify (ETHNIC_NAME invisible);
alter table COS_PEOPLE modify (RELIGION_NAME invisible);
alter table COS_PEOPLE modify (PROVINCE_NAME invisible);
alter table COS_PEOPLE modify (DISTRICT_NAME invisible);
alter table COS_PEOPLE modify (COMMUNE_NAME invisible);
alter table COS_PEOPLE modify (ADDRESS invisible);
alter table COS_PEOPLE modify (NOTE invisible);
alter table COS_PEOPLE modify (VIR_PEOPLE_NAME invisible);
alter table COS_PEOPLE modify (VIR_ADDRESS invisible);
alter table COS_PEOPLE modify (WORK_PLACE invisible);
alter table COS_PEOPLE modify (MTCN_ID invisible);
alter table COS_PEOPLE modify (GUARDIAN_ID invisible);
alter table COS_PEOPLE modify (GUARDIAN_RELATIONSHIP invisible);
alter table COS_PEOPLE modify (LAST_CARD_CODE invisible);
alter table COS_PEOPLE modify (FINGERPRINT invisible);
alter table COS_PEOPLE modify (IS_HAS_NOT_DAY_DOB invisible);
alter table COS_PEOPLE modify (BRANCH_CODE invisible);
alter table COS_PEOPLE modify (BRANCH_NAME invisible);


alter table COS_PEOPLE modify (VIR_PEOPLE_NAME visible);
alter table COS_PEOPLE modify (DOB visible);
alter table COS_PEOPLE modify (IS_HAS_NOT_DAY_DOB visible);
alter table COS_PEOPLE modify (GENDER_ID visible);
alter table COS_PEOPLE modify (FINGERPRINT visible);
alter table COS_PEOPLE modify (LAST_CARD_CODE visible);
alter table COS_PEOPLE modify (BRANCH_CODE visible);
alter table COS_PEOPLE modify (BRANCH_NAME visible);
alter table COS_PEOPLE modify (GUARDIAN_ID visible);
alter table COS_PEOPLE modify (GUARDIAN_RELATIONSHIP visible);
alter table COS_PEOPLE modify (PHONE visible);
alter table COS_PEOPLE modify (EMAIL visible);
alter table COS_PEOPLE modify (CMND_NUMBER visible);
alter table COS_PEOPLE modify (CMND_DATE visible);
alter table COS_PEOPLE modify (CMND_PLACE visible);
alter table COS_PEOPLE modify (WORK_PLACE visible);
alter table COS_PEOPLE modify (NATIONAL_NAME visible);
alter table COS_PEOPLE modify (ETHNIC_NAME visible);
alter table COS_PEOPLE modify (RELIGION_NAME visible);
alter table COS_PEOPLE modify (PROVINCE_NAME visible);
alter table COS_PEOPLE modify (DISTRICT_NAME visible);
alter table COS_PEOPLE modify (COMMUNE_NAME visible);
alter table COS_PEOPLE modify (ADDRESS visible);
alter table COS_PEOPLE modify (VIR_ADDRESS visible);
alter table COS_PEOPLE modify (NOTE visible);
alter table COS_PEOPLE modify (LOGINNAME visible);
alter table COS_PEOPLE modify (MTCN_ID visible);

CREATE OR REPLACE VIEW V_COS_PEOPLE
AS SELECT PEOP.*,
GEND.GENDER_CODE,GEND.GENDER_NAME,
MTCN.MTCN_CODE,
GUAR.PEOPLE_CODE AS GUARDIAN_CODE,GUAR.VIR_PEOPLE_NAME AS GUARDIAN_NAME,GUAR.PHONE AS GUARDIAN_PHONE,GUAR.CMND_NUMBER AS GUARDIAN_CMND_NUMBER,GUAR.CMND_DATE AS GUARDIAN_CMND_DATE,GUAR.CMND_PLACE AS GUARDIAN_CMND_PLACE
FROM COS_PEOPLE PEOP
LEFT JOIN COS_GENDER GEND ON PEOP.GENDER_ID = GEND.ID
LEFT JOIN COS_MTCN MTCN ON PEOP.MTCN_ID = MTCN.ID
LEFT JOIN COS_PEOPLE GUAR ON PEOP.GUARDIAN_ID = GUAR.ID;

ALTER VIEW V_COS_PEOPLE
ADD CONSTRAINT V_COS_PEOPLE_ PRIMARY KEY 
(
  ID 
)
DISABLE;

