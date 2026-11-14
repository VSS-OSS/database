ALTER TABLE AOS_ACCOUNT 
ADD (IS_FOR_TMT NUMBER(2) );

COMMENT ON COLUMN AOS_ACCOUNT.IS_FOR_TMT IS '1-Chi de giao dich tien mat (danh cho loai tai khoan doanh nghiep)';

ALTER TABLE "AOS_RS"."AOS_ACCOUNT" ADD CONSTRAINT "AOS_ACCOUNT_CHK4" CHECK (CASE WHEN IS_FOR_TMT IS NOT NULL THEN BRANCH_CODE ELSE '0' END IS NOT NULL) ENABLE;

ALTER TABLE AOS_ACCOUNT 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

alter table AOS_ACCOUNT modify (PRIORITY invisible);
alter table AOS_ACCOUNT modify (NO_PIN_LIMIT invisible);
alter table AOS_ACCOUNT modify (SERVICE_CODE invisible);
alter table AOS_ACCOUNT modify (CARD_CODE invisible);
alter table AOS_ACCOUNT modify (PEOPLE_CODE invisible);
alter table AOS_ACCOUNT modify (FIRST_NAME invisible);
alter table AOS_ACCOUNT modify (LAST_NAME invisible);
alter table AOS_ACCOUNT modify (VIR_PEOPLE_NAME invisible);
alter table AOS_ACCOUNT modify (DOB invisible);
alter table AOS_ACCOUNT modify (GENDER_ID invisible);
alter table AOS_ACCOUNT modify (GENDER_NAME invisible);
alter table AOS_ACCOUNT modify (CMND_NUMBER invisible);
alter table AOS_ACCOUNT modify (CMND_DATE invisible);
alter table AOS_ACCOUNT modify (CMND_PLACE invisible);
alter table AOS_ACCOUNT modify (EMAIL invisible);
alter table AOS_ACCOUNT modify (PHONE invisible);
alter table AOS_ACCOUNT modify (ADDRESS invisible);
alter table AOS_ACCOUNT modify (BRANCH_CODE invisible);
alter table AOS_ACCOUNT modify (BRANCH_NAME invisible);
alter table AOS_ACCOUNT modify (BANK_CARD_CODE invisible);
alter table AOS_ACCOUNT modify (BANK_ACCOUNT_CODE invisible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK invisible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK_FAIL invisible);
alter table AOS_ACCOUNT modify (SYNC_BANK_FAIL_COUNT invisible);
alter table AOS_ACCOUNT modify (PGW_RESULT_CODE invisible);
alter table AOS_ACCOUNT modify (IS_FOR_TMT invisible);
alter table AOS_ACCOUNT modify (IS_HAS_NOT_DAY_DOB invisible);

alter table AOS_ACCOUNT modify (IS_FOR_TMT visible);
alter table AOS_ACCOUNT modify (BRANCH_CODE visible);
alter table AOS_ACCOUNT modify (BRANCH_NAME visible);
alter table AOS_ACCOUNT modify (PRIORITY visible);
alter table AOS_ACCOUNT modify (NO_PIN_LIMIT visible);
alter table AOS_ACCOUNT modify (SERVICE_CODE visible);
alter table AOS_ACCOUNT modify (CARD_CODE visible);
alter table AOS_ACCOUNT modify (PEOPLE_CODE visible);
alter table AOS_ACCOUNT modify (FIRST_NAME visible);
alter table AOS_ACCOUNT modify (LAST_NAME visible);
alter table AOS_ACCOUNT modify (VIR_PEOPLE_NAME visible);
alter table AOS_ACCOUNT modify (DOB visible);
alter table AOS_ACCOUNT modify (IS_HAS_NOT_DAY_DOB visible);
alter table AOS_ACCOUNT modify (GENDER_ID visible);
alter table AOS_ACCOUNT modify (GENDER_NAME visible);
alter table AOS_ACCOUNT modify (CMND_NUMBER visible);
alter table AOS_ACCOUNT modify (CMND_DATE visible);
alter table AOS_ACCOUNT modify (CMND_PLACE visible);
alter table AOS_ACCOUNT modify (EMAIL visible);
alter table AOS_ACCOUNT modify (PHONE visible);
alter table AOS_ACCOUNT modify (ADDRESS visible);
alter table AOS_ACCOUNT modify (BANK_CARD_CODE visible);
alter table AOS_ACCOUNT modify (BANK_ACCOUNT_CODE visible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK visible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK_FAIL visible);
alter table AOS_ACCOUNT modify (SYNC_BANK_FAIL_COUNT visible);
alter table AOS_ACCOUNT modify (PGW_RESULT_CODE visible);

CREATE OR REPLACE VIEW V_AOS_ACCOUNT
AS SELECT ACCO.*,
ACTY.ACCOUNT_TYPE_CODE,ACTY.ACCOUNT_TYPE_NAME,ACTY.BANK_CODE,ACTY.IS_ALLOW_TMT,ACTY.BRANCH_CODES,ACTY.OWNER_BRANCH_CODE,ACTY.IS_ACTIVE AS ACCOUNT_TYPE_IS_ACTIVE
FROM AOS_ACCOUNT ACCO
JOIN AOS_ACCOUNT_TYPE ACTY ON ACCO.ACCOUNT_TYPE_ID = ACTY.ID;

ALTER VIEW V_AOS_ACCOUNT
ADD CONSTRAINT V_AOS_ACCOUNT_ PRIMARY KEY 
(
  ID 
)
DISABLE;

