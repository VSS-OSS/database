ALTER TABLE SDT_SALE 
ADD (DOB NUMBER(14) );

ALTER TABLE SDT_SALE 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SDT_SALE 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SDT_SALE 
ADD (ADDRESS VARCHAR2(600) );

ALTER TABLE SDT_REQUEST
ADD (DOB NUMBER(14) );

ALTER TABLE SDT_REQUEST
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SDT_REQUEST
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SDT_REQUEST
ADD (ADDRESS VARCHAR2(600) );

alter table SDT_REQUEST modify (BRANCH_CODE invisible);
alter table SDT_REQUEST modify (BRANCH_NAME invisible);
alter table SDT_REQUEST modify (SEND_ACCOUNT_CODE invisible);
alter table SDT_REQUEST modify (SEND_ACCOUNT_TYPE_NAME invisible);
alter table SDT_REQUEST modify (BANK_SEND_ACCOUNT_CODE invisible);
alter table SDT_REQUEST modify (RECEIVE_ACCOUNT_CODE invisible);
alter table SDT_REQUEST modify (RECEIVE_ACCOUNT_TYPE_NAME invisible);
alter table SDT_REQUEST modify (BANK_RECEIVE_ACCOUNT_CODE invisible);
alter table SDT_REQUEST modify (TOTAL_PRICE invisible);
alter table SDT_REQUEST modify (DISCOUNT_PRICE invisible);
alter table SDT_REQUEST modify (CLIENT_TRACE invisible);
alter table SDT_REQUEST modify (IS_CONFIRM invisible);
alter table SDT_REQUEST modify (BANK_CODE invisible);
alter table SDT_REQUEST modify (BRANCH_CODE visible);
alter table SDT_REQUEST modify (BRANCH_NAME visible);
alter table SDT_REQUEST modify (SEND_ACCOUNT_CODE visible);
alter table SDT_REQUEST modify (SEND_ACCOUNT_TYPE_NAME visible);
alter table SDT_REQUEST modify (BANK_SEND_ACCOUNT_CODE visible);
alter table SDT_REQUEST modify (RECEIVE_ACCOUNT_CODE visible);
alter table SDT_REQUEST modify (RECEIVE_ACCOUNT_TYPE_NAME visible);
alter table SDT_REQUEST modify (BANK_RECEIVE_ACCOUNT_CODE visible);
alter table SDT_REQUEST modify (TOTAL_PRICE visible);
alter table SDT_REQUEST modify (DISCOUNT_PRICE visible);
alter table SDT_REQUEST modify (CLIENT_TRACE visible);
alter table SDT_REQUEST modify (IS_CONFIRM visible);
alter table SDT_REQUEST modify (BANK_CODE visible);
alter table SDT_SALE modify (BRANCH_CODE invisible);
alter table SDT_SALE modify (BRANCH_NAME invisible);
alter table SDT_SALE modify (SEND_ACCOUNT_CODE invisible);
alter table SDT_SALE modify (SEND_ACCOUNT_TYPE_NAME invisible);
alter table SDT_SALE modify (BANK_SEND_ACCOUNT_CODE invisible);
alter table SDT_SALE modify (RECEIVE_ACCOUNT_CODE invisible);
alter table SDT_SALE modify (RECEIVE_ACCOUNT_TYPE_NAME invisible);
alter table SDT_SALE modify (BANK_RECEIVE_ACCOUNT_CODE invisible);
alter table SDT_SALE modify (TOTAL_PRICE invisible);
alter table SDT_SALE modify (DISCOUNT_PRICE invisible);
alter table SDT_SALE modify (OTP invisible);
alter table SDT_SALE modify (BANK_FEE invisible);
alter table SDT_SALE modify (BANK_SEND_ACCOUNT_BALANCE invisible);
alter table SDT_SALE modify (CLIENT_TRACE invisible);
alter table SDT_SALE modify (SYNC_TIG_TYPE_ID invisible);
alter table SDT_SALE modify (CANCEL_TYPE_ID invisible);
alter table SDT_SALE modify (TERMINAL_CODE invisible);
alter table SDT_SALE modify (BRANCH_RESULT_CODE invisible);
alter table SDT_SALE modify (BRANCH_TOTAL_PRICE invisible);
alter table SDT_SALE modify (BANK_RESULT_CODE invisible);
alter table SDT_SALE modify (BANK_TOTAL_PRICE invisible);
alter table SDT_SALE modify (SETTLEMENT_TIME invisible);
alter table SDT_SALE modify (TRANSACTION_INFO invisible);
alter table SDT_SALE modify (BRANCH_CODE visible);
alter table SDT_SALE modify (BRANCH_NAME visible);
alter table SDT_SALE modify (SEND_ACCOUNT_CODE visible);
alter table SDT_SALE modify (SEND_ACCOUNT_TYPE_NAME visible);
alter table SDT_SALE modify (BANK_SEND_ACCOUNT_CODE visible);
alter table SDT_SALE modify (RECEIVE_ACCOUNT_CODE visible);
alter table SDT_SALE modify (RECEIVE_ACCOUNT_TYPE_NAME visible);
alter table SDT_SALE modify (BANK_RECEIVE_ACCOUNT_CODE visible);
alter table SDT_SALE modify (TOTAL_PRICE visible);
alter table SDT_SALE modify (DISCOUNT_PRICE visible);
alter table SDT_SALE modify (OTP visible);
alter table SDT_SALE modify (BANK_FEE visible);
alter table SDT_SALE modify (BANK_SEND_ACCOUNT_BALANCE visible);
alter table SDT_SALE modify (CLIENT_TRACE visible);
alter table SDT_SALE modify (SYNC_TIG_TYPE_ID visible);
alter table SDT_SALE modify (CANCEL_TYPE_ID visible);
alter table SDT_SALE modify (TERMINAL_CODE visible);
alter table SDT_SALE modify (BRANCH_RESULT_CODE visible);
alter table SDT_SALE modify (BRANCH_TOTAL_PRICE visible);
alter table SDT_SALE modify (BANK_RESULT_CODE visible);
alter table SDT_SALE modify (BANK_TOTAL_PRICE visible);
alter table SDT_SALE modify (SETTLEMENT_TIME visible);
alter table SDT_SALE modify (TRANSACTION_INFO visible);

ALTER TABLE "SDT_RS"."SDT_SALE" ADD CONSTRAINT "SDT_SALE_CHK4" CHECK (LENGTH(DOB) = 14) ENABLE;
