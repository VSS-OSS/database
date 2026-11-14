DROP INDEX TMT_DEPOSIT_INDEX5;

ALTER TABLE TMT_DEPOSIT 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE TMT_DEPOSIT RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

ALTER TABLE TMT_WITHDRAW 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE TMT_WITHDRAW RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_CODE invisible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_TYPE_NAME invisible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_CODE invisible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_TYPE_NAME invisible);
alter table TMT_DEPOSIT modify (TOTAL_PRICE invisible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_CODE invisible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_NAME invisible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_CODE visible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_TYPE_NAME visible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_CODE visible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_TYPE_NAME visible);
alter table TMT_DEPOSIT modify (TOTAL_PRICE visible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_CODE visible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_NAME visible);

alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_CODE invisible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_TYPE_NAME invisible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_CODE invisible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_TYPE_NAME invisible);
alter table TMT_WITHDRAW modify (TOTAL_PRICE invisible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_CODE invisible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_NAME invisible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_CODE visible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_TYPE_NAME visible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_CODE visible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_TYPE_NAME visible);
alter table TMT_WITHDRAW modify (TOTAL_PRICE visible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_CODE visible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_NAME visible);

ALTER TABLE TMT_DEPOSIT 
ADD (TRANSACTION_INFO VARCHAR2(100) );

ALTER TABLE TMT_WITHDRAW 
ADD (TRANSACTION_INFO VARCHAR2(100) );

alter table TMT_WITHDRAW modify (RESULT_CODE invisible);
alter table TMT_WITHDRAW modify (RESULT_DESCRIPTION invisible);
alter table TMT_WITHDRAW modify (EXECUTE_LOGINNAME invisible);
alter table TMT_WITHDRAW modify (EXECUTE_USERNAME invisible);
alter table TMT_WITHDRAW modify (SERVICE_CODE invisible);
alter table TMT_WITHDRAW modify (CARD_CODE invisible);
alter table TMT_WITHDRAW modify (PEOPLE_CODE invisible);
alter table TMT_WITHDRAW modify (FIRST_NAME invisible);
alter table TMT_WITHDRAW modify (LAST_NAME invisible);
alter table TMT_WITHDRAW modify (PEOPLE_NAME invisible);
alter table TMT_WITHDRAW modify (BRANCH_NAME invisible);
alter table TMT_WITHDRAW modify (BRANCH_CODE invisible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_CODE invisible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_TYPE_NAME invisible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_CODE invisible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_TYPE_NAME invisible);
alter table TMT_WITHDRAW modify (TOTAL_PRICE invisible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_CODE invisible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_NAME invisible);
alter table TMT_WITHDRAW modify (RESULT_CODE visible);
alter table TMT_WITHDRAW modify (RESULT_DESCRIPTION visible);
alter table TMT_WITHDRAW modify (EXECUTE_LOGINNAME visible);
alter table TMT_WITHDRAW modify (EXECUTE_USERNAME visible);
alter table TMT_WITHDRAW modify (SERVICE_CODE visible);
alter table TMT_WITHDRAW modify (CARD_CODE visible);
alter table TMT_WITHDRAW modify (PEOPLE_CODE visible);
alter table TMT_WITHDRAW modify (FIRST_NAME visible);
alter table TMT_WITHDRAW modify (LAST_NAME visible);
alter table TMT_WITHDRAW modify (PEOPLE_NAME visible);
alter table TMT_WITHDRAW modify (BRANCH_NAME visible);
alter table TMT_WITHDRAW modify (BRANCH_CODE visible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_CODE visible);
alter table TMT_WITHDRAW modify (WITHDRAW_ACCOUNT_TYPE_NAME visible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_CODE visible);
alter table TMT_WITHDRAW modify (SYMMETRY_ACCOUNT_TYPE_NAME visible);
alter table TMT_WITHDRAW modify (TOTAL_PRICE visible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_CODE visible);
alter table TMT_WITHDRAW modify (EXECUTE_ROOM_NAME visible);

alter table TMT_DEPOSIT modify (RESULT_CODE invisible);
alter table TMT_DEPOSIT modify (RESULT_DESCRIPTION invisible);
alter table TMT_DEPOSIT modify (EXECUTE_LOGINNAME invisible);
alter table TMT_DEPOSIT modify (EXECUTE_USERNAME invisible);
alter table TMT_DEPOSIT modify (SERVICE_CODE invisible);
alter table TMT_DEPOSIT modify (CARD_CODE invisible);
alter table TMT_DEPOSIT modify (PEOPLE_CODE invisible);
alter table TMT_DEPOSIT modify (FIRST_NAME invisible);
alter table TMT_DEPOSIT modify (LAST_NAME invisible);
alter table TMT_DEPOSIT modify (PEOPLE_NAME invisible);
alter table TMT_DEPOSIT modify (BRANCH_NAME invisible);
alter table TMT_DEPOSIT modify (BRANCH_CODE invisible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_CODE invisible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_TYPE_NAME invisible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_CODE invisible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_TYPE_NAME invisible);
alter table TMT_DEPOSIT modify (TOTAL_PRICE invisible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_CODE invisible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_NAME invisible);
alter table TMT_DEPOSIT modify (RESULT_CODE visible);
alter table TMT_DEPOSIT modify (RESULT_DESCRIPTION visible);
alter table TMT_DEPOSIT modify (EXECUTE_LOGINNAME visible);
alter table TMT_DEPOSIT modify (EXECUTE_USERNAME visible);
alter table TMT_DEPOSIT modify (SERVICE_CODE visible);
alter table TMT_DEPOSIT modify (CARD_CODE visible);
alter table TMT_DEPOSIT modify (PEOPLE_CODE visible);
alter table TMT_DEPOSIT modify (FIRST_NAME visible);
alter table TMT_DEPOSIT modify (LAST_NAME visible);
alter table TMT_DEPOSIT modify (PEOPLE_NAME visible);
alter table TMT_DEPOSIT modify (BRANCH_NAME visible);
alter table TMT_DEPOSIT modify (BRANCH_CODE visible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_CODE visible);
alter table TMT_DEPOSIT modify (DEPOSIT_ACCOUNT_TYPE_NAME visible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_CODE visible);
alter table TMT_DEPOSIT modify (SYMMETRY_ACCOUNT_TYPE_NAME visible);
alter table TMT_DEPOSIT modify (TOTAL_PRICE visible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_CODE visible);
alter table TMT_DEPOSIT modify (EXECUTE_ROOM_NAME visible);

