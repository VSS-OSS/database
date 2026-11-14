ALTER TABLE TMT_DEPOSIT 
ADD (DOB NUMBER(14) );

ALTER TABLE TMT_DEPOSIT 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE TMT_DEPOSIT 
ADD (ADDRESS VARCHAR2(600) );

ALTER TABLE TMT_DEPOSIT 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE TMT_WITHDRAW 
ADD (DOB NUMBER(14) );

ALTER TABLE TMT_WITHDRAW 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE TMT_WITHDRAW 
ADD (ADDRESS VARCHAR2(600) );

ALTER TABLE TMT_WITHDRAW 
ADD (GENDER_NAME VARCHAR2(100) );

alter table TMT_DEPOSIT modify (BRANCH_NAME invisible);
alter table TMT_DEPOSIT modify (BRANCH_CODE invisible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_CODE invisible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_TYPE_NAME invisible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_CODE invisible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_TYPE_NAME invisible);
alter table TMT_DEPOSIT modify (TOTAL_PRICE invisible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_CODE invisible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_NAME invisible);
alter table TMT_DEPOSIT modify (DOB invisible);
alter table TMT_DEPOSIT modify (IS_HAS_NOT_DAY_DOB invisible);
alter table TMT_DEPOSIT modify (ADDRESS invisible);
alter table TMT_DEPOSIT modify (GENDER_NAME invisible);

alter table TMT_DEPOSIT modify (DOB visible);
alter table TMT_DEPOSIT modify (IS_HAS_NOT_DAY_DOB visible);
alter table TMT_DEPOSIT modify (GENDER_NAME visible);
alter table TMT_DEPOSIT modify (ADDRESS visible);
alter table TMT_DEPOSIT modify (BRANCH_NAME visible);
alter table TMT_DEPOSIT modify (BRANCH_CODE visible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_CODE visible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_TYPE_NAME visible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_CODE visible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_TYPE_NAME visible);
alter table TMT_DEPOSIT modify (TOTAL_PRICE visible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_CODE visible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_NAME visible);


alter table TMT_WITHDRAW modify (BRANCH_NAME invisible);
alter table TMT_WITHDRAW modify (BRANCH_CODE invisible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_CODE invisible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_TYPE_NAME invisible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_CODE invisible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_TYPE_NAME invisible);
alter table TMT_WITHDRAW modify (TOTAL_PRICE invisible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_CODE invisible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_NAME invisible);
alter table TMT_WITHDRAW modify (DOB invisible);
alter table TMT_WITHDRAW modify (IS_HAS_NOT_DAY_DOB invisible);
alter table TMT_WITHDRAW modify (ADDRESS invisible);
alter table TMT_WITHDRAW modify (GENDER_NAME invisible);

alter table TMT_WITHDRAW modify (DOB visible);
alter table TMT_WITHDRAW modify (IS_HAS_NOT_DAY_DOB visible);
alter table TMT_WITHDRAW modify (GENDER_NAME visible);
alter table TMT_WITHDRAW modify (ADDRESS visible);
alter table TMT_WITHDRAW modify (BRANCH_NAME visible);
alter table TMT_WITHDRAW modify (BRANCH_CODE visible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_CODE visible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_TYPE_NAME visible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_CODE visible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_TYPE_NAME visible);
alter table TMT_WITHDRAW modify (TOTAL_PRICE visible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_CODE visible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_NAME visible);

ALTER TABLE "TMT_RS"."TMT_DEPOSIT" ADD CONSTRAINT "TMT_DEPOSIT_CHK4" CHECK (LENGTH(DOB) = 14) ENABLE;
ALTER TABLE "TMT_RS"."TMT_WITHDRAW" ADD CONSTRAINT "TMT_WITHDRAW_CHK4" CHECK (LENGTH(DOB) = 14) ENABLE;
