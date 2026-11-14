ALTER TABLE AOS_ACCOUNT 
ADD (GENDER_ID NUMBER(19) );

ALTER TABLE AOS_ACCOUNT 
ADD (EMAIL VARCHAR2(100) );

ALTER TABLE AOS_ACCOUNT 
ADD (PHONE VARCHAR2(20) );

ALTER TABLE AOS_ACCOUNT 
ADD (CMND_DATE NUMBER(14) );

ALTER TABLE AOS_ACCOUNT 
ADD (CMND_PLACE VARCHAR2(100) );

ALTER TABLE AOS_ACCOUNT 
ADD (ADDRESS VARCHAR2(1000) );

alter table AOS_ACCOUNT modify (GENDER_NAME invisible);
alter table AOS_ACCOUNT modify (CMND_NUMBER invisible);
alter table AOS_ACCOUNT modify (BRANCH_CODE invisible);
alter table AOS_ACCOUNT modify (BRANCH_NAME invisible);
alter table AOS_ACCOUNT modify (BANK_CARD_CODE invisible);
alter table AOS_ACCOUNT modify (BANK_ACCOUNT_CODE invisible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK invisible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK_FAIL invisible);
alter table AOS_ACCOUNT modify (SYNC_BANK_FAIL_COUNT invisible);
alter table AOS_ACCOUNT modify (PGW_RESULT_CODE invisible);
alter table AOS_ACCOUNT modify (GENDER_ID invisible);
alter table AOS_ACCOUNT modify (EMAIL invisible);
alter table AOS_ACCOUNT modify (PHONE invisible);
alter table AOS_ACCOUNT modify (CMND_DATE invisible);
alter table AOS_ACCOUNT modify (CMND_PLACE invisible);
alter table AOS_ACCOUNT modify (ADDRESS invisible);

alter table AOS_ACCOUNT modify (GENDER_ID visible);
alter table AOS_ACCOUNT modify (GENDER_NAME visible);
alter table AOS_ACCOUNT modify (CMND_NUMBER visible);
alter table AOS_ACCOUNT modify (CMND_DATE visible);
alter table AOS_ACCOUNT modify (CMND_PLACE visible);
alter table AOS_ACCOUNT modify (EMAIL visible);
alter table AOS_ACCOUNT modify (PHONE visible);
alter table AOS_ACCOUNT modify (ADDRESS visible);
alter table AOS_ACCOUNT modify (BRANCH_CODE visible);
alter table AOS_ACCOUNT modify (BRANCH_NAME visible);
alter table AOS_ACCOUNT modify (BANK_CARD_CODE visible);
alter table AOS_ACCOUNT modify (BANK_ACCOUNT_CODE visible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK visible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK_FAIL visible);
alter table AOS_ACCOUNT modify (SYNC_BANK_FAIL_COUNT visible);
alter table AOS_ACCOUNT modify (PGW_RESULT_CODE visible);

ALTER TABLE "AOS_RS"."AOS_ACCOUNT" ADD CONSTRAINT "AOS_ACCOUNT_CHK3" CHECK (LENGTH(CMND_DATE) = 14) ENABLE;

CREATE OR REPLACE VIEW V_AOS_ACCOUNT
AS SELECT ACCO.*,
ACTY.ACCOUNT_TYPE_CODE,ACTY.ACCOUNT_TYPE_NAME,ACTY.BANK_CODE,ACTY.IS_ALLOW_TMT,ACTY.BRANCH_CODES,ACTY.OWNER_BRANCH_CODE
FROM AOS_ACCOUNT ACCO
JOIN AOS_ACCOUNT_TYPE ACTY ON ACCO.ACCOUNT_TYPE_ID = ACTY.ID;

ALTER VIEW V_AOS_ACCOUNT
ADD CONSTRAINT V_AOS_ACCOUNT_ PRIMARY KEY 
(
  ID 
)
DISABLE;

