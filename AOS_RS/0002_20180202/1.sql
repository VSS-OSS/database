ALTER TABLE AOS_ACCOUNT 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE AOS_ACCOUNT 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE AOS_ACCOUNT 
ADD (DOB NUMBER(14) );

ALTER TABLE AOS_ACCOUNT 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE AOS_ACCOUNT 
ADD (PEOPLE_NAME VARCHAR2(150) );

CREATE INDEX AOS_ACCOUNT_INDEX3 ON AOS_ACCOUNT (CARD_CODE);

CREATE INDEX AOS_ACCOUNT_INDEX4 ON AOS_ACCOUNT (PEOPLE_CODE);

CREATE INDEX AOS_ACCOUNT_INDEX6 ON AOS_ACCOUNT (SERVICE_CODE);

CREATE INDEX AOS_ACCOUNT_INDEX7 ON AOS_ACCOUNT (BANK_CARD_CODE);

CREATE INDEX AOS_ACCOUNT_INDEX8 ON AOS_ACCOUNT (BANK_ACCOUNT_CODE);

CREATE INDEX AOS_JOURNAL_ENTRY_INDEX3 ON AOS_JOURNAL_ENTRY (TRANSACTION_CODE);

alter table AOS_ACCOUNT modify (PEOPLE_CODE invisible);
alter table AOS_ACCOUNT modify (ENTERPRISE_ID invisible);
alter table AOS_ACCOUNT modify (PRIORITY invisible);
alter table AOS_ACCOUNT modify (NO_PIN_LIMIT invisible);
alter table AOS_ACCOUNT modify (CARD_CODE invisible);
alter table AOS_ACCOUNT modify (SERVICE_CODE invisible);
alter table AOS_ACCOUNT modify (BANK_CARD_CODE invisible);
alter table AOS_ACCOUNT modify (BANK_ACCOUNT_CODE invisible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK invisible);
alter table AOS_ACCOUNT modify (PGW_RESULT_CODE invisible);
alter table AOS_ACCOUNT modify (FIRST_NAME invisible);
alter table AOS_ACCOUNT modify (LAST_NAME invisible);
alter table AOS_ACCOUNT modify (DOB invisible);
alter table AOS_ACCOUNT modify (GENDER_NAME invisible);
alter table AOS_ACCOUNT modify (PEOPLE_NAME invisible);

alter table AOS_ACCOUNT modify (SERVICE_CODE visible);
alter table AOS_ACCOUNT modify (CARD_CODE visible);
alter table AOS_ACCOUNT modify (BANK_CARD_CODE visible);
alter table AOS_ACCOUNT modify (BANK_ACCOUNT_CODE visible);
alter table AOS_ACCOUNT modify (IS_SYNC_BANK visible);
alter table AOS_ACCOUNT modify (PGW_RESULT_CODE visible);
alter table AOS_ACCOUNT modify (PEOPLE_CODE visible);
alter table AOS_ACCOUNT modify (FIRST_NAME visible);
alter table AOS_ACCOUNT modify (LAST_NAME visible);
alter table AOS_ACCOUNT modify (DOB visible);
alter table AOS_ACCOUNT modify (GENDER_NAME visible);
alter table AOS_ACCOUNT modify (PEOPLE_NAME visible);
alter table AOS_ACCOUNT modify (ENTERPRISE_ID visible);
alter table AOS_ACCOUNT modify (PRIORITY visible);
alter table AOS_ACCOUNT modify (NO_PIN_LIMIT visible);

ALTER TABLE AOS_ACCOUNT ADD (VIR_PEOPLE_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE AOS_ACCOUNT 
DROP COLUMN PEOPLE_NAME;

alter table AOS_ACCOUNT modify (DOB invisible);
alter table AOS_ACCOUNT modify (GENDER_NAME invisible);
alter table AOS_ACCOUNT modify (ENTERPRISE_ID invisible);
alter table AOS_ACCOUNT modify (PRIORITY invisible);
alter table AOS_ACCOUNT modify (NO_PIN_LIMIT invisible);
alter table AOS_ACCOUNT modify (DOB visible);
alter table AOS_ACCOUNT modify (GENDER_NAME visible);
alter table AOS_ACCOUNT modify (ENTERPRISE_ID visible);
alter table AOS_ACCOUNT modify (PRIORITY visible);
alter table AOS_ACCOUNT modify (NO_PIN_LIMIT visible);

