ALTER TABLE YTT_SALE 
ADD (DOB NUMBER(14) );

ALTER TABLE YTT_SALE 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE YTT_SALE 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE YTT_SALE 
ADD (ADDRESS VARCHAR2(600) );

ALTER TABLE YTT_TRANSFER 
ADD (DOB NUMBER(14) );

ALTER TABLE YTT_TRANSFER 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE YTT_TRANSFER 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE YTT_TRANSFER 
ADD (ADDRESS VARCHAR2(600) );


alter table YTT_SALE modify (BRANCH_CODE invisible);
alter table YTT_SALE modify (BRANCH_NAME invisible);
alter table YTT_SALE modify (SEND_ACCOUNT_CODE invisible);
alter table YTT_SALE modify (SEND_ACCOUNT_TYPE_NAME invisible);
alter table YTT_SALE modify (BANK_SEND_ACCOUNT_CODE invisible);
alter table YTT_SALE modify (RECEIVE_ACCOUNT_CODE invisible);
alter table YTT_SALE modify (RECEIVE_ACCOUNT_TYPE_NAME invisible);
alter table YTT_SALE modify (BANK_RECEIVE_ACCOUNT_CODE invisible);
alter table YTT_SALE modify (TOTAL_PRICE invisible);
alter table YTT_SALE modify (PIN_CODE invisible);
alter table YTT_SALE modify (BANK_FEE invisible);
alter table YTT_SALE modify (BANK_SEND_ACCOUNT_BALANCE invisible);
alter table YTT_SALE modify (CLIENT_TRACE invisible);
alter table YTT_SALE modify (EXECUTE_ROOM_CODE invisible);
alter table YTT_SALE modify (EXECUTE_ROOM_NAME invisible);
alter table YTT_SALE modify (CANCEL_TYPE_ID invisible);
alter table YTT_SALE modify (BRANCH_RESULT_CODE invisible);
alter table YTT_SALE modify (BRANCH_TOTAL_PRICE invisible);
alter table YTT_SALE modify (BANK_RESULT_CODE invisible);
alter table YTT_SALE modify (BANK_TOTAL_PRICE invisible);
alter table YTT_SALE modify (SETTLEMENT_TIME invisible);
alter table YTT_SALE modify (BRANCH_CODE visible);
alter table YTT_SALE modify (BRANCH_NAME visible);
alter table YTT_SALE modify (SEND_ACCOUNT_CODE visible);
alter table YTT_SALE modify (SEND_ACCOUNT_TYPE_NAME visible);
alter table YTT_SALE modify (BANK_SEND_ACCOUNT_CODE visible);
alter table YTT_SALE modify (RECEIVE_ACCOUNT_CODE visible);
alter table YTT_SALE modify (RECEIVE_ACCOUNT_TYPE_NAME visible);
alter table YTT_SALE modify (BANK_RECEIVE_ACCOUNT_CODE visible);
alter table YTT_SALE modify (TOTAL_PRICE visible);
alter table YTT_SALE modify (PIN_CODE visible);
alter table YTT_SALE modify (BANK_FEE visible);
alter table YTT_SALE modify (BANK_SEND_ACCOUNT_BALANCE visible);
alter table YTT_SALE modify (CLIENT_TRACE visible);
alter table YTT_SALE modify (EXECUTE_ROOM_CODE visible);
alter table YTT_SALE modify (EXECUTE_ROOM_NAME visible);
alter table YTT_SALE modify (CANCEL_TYPE_ID visible);
alter table YTT_SALE modify (BRANCH_RESULT_CODE visible);
alter table YTT_SALE modify (BRANCH_TOTAL_PRICE visible);
alter table YTT_SALE modify (BANK_RESULT_CODE visible);
alter table YTT_SALE modify (BANK_TOTAL_PRICE visible);
alter table YTT_SALE modify (SETTLEMENT_TIME visible);


alter table YTT_TRANSFER modify (BRANCH_CODE invisible);
alter table YTT_TRANSFER modify (BRANCH_NAME invisible);
alter table YTT_TRANSFER modify (SEND_ACCOUNT_CODE invisible);
alter table YTT_TRANSFER modify (SEND_ACCOUNT_TYPE_NAME invisible);
alter table YTT_TRANSFER modify (RECEIVE_ACCOUNT_CODE invisible);
alter table YTT_TRANSFER modify (RECEIVE_ACCOUNT_TYPE_NAME invisible);
alter table YTT_TRANSFER modify (TOTAL_PRICE invisible);
alter table YTT_TRANSFER modify (CLIENT_TRACE invisible);
alter table YTT_TRANSFER modify (EXECUTE_ROOM_CODE invisible);
alter table YTT_TRANSFER modify (EXECUTE_ROOM_NAME invisible);
alter table YTT_TRANSFER modify (CANCEL_TYPE_ID invisible);
alter table YTT_TRANSFER modify (BRANCH_RESULT_CODE invisible);
alter table YTT_TRANSFER modify (BRANCH_TOTAL_PRICE invisible);
alter table YTT_TRANSFER modify (SETTLEMENT_TIME invisible);
alter table YTT_TRANSFER modify (BRANCH_CODE visible);
alter table YTT_TRANSFER modify (BRANCH_NAME visible);
alter table YTT_TRANSFER modify (SEND_ACCOUNT_CODE visible);
alter table YTT_TRANSFER modify (SEND_ACCOUNT_TYPE_NAME visible);
alter table YTT_TRANSFER modify (RECEIVE_ACCOUNT_CODE visible);
alter table YTT_TRANSFER modify (RECEIVE_ACCOUNT_TYPE_NAME visible);
alter table YTT_TRANSFER modify (TOTAL_PRICE visible);
alter table YTT_TRANSFER modify (CLIENT_TRACE visible);
alter table YTT_TRANSFER modify (EXECUTE_ROOM_CODE visible);
alter table YTT_TRANSFER modify (EXECUTE_ROOM_NAME visible);
alter table YTT_TRANSFER modify (CANCEL_TYPE_ID visible);
alter table YTT_TRANSFER modify (BRANCH_RESULT_CODE visible);
alter table YTT_TRANSFER modify (BRANCH_TOTAL_PRICE visible);
alter table YTT_TRANSFER modify (SETTLEMENT_TIME visible);

ALTER TABLE "YTT_RS"."YTT_SALE" ADD CONSTRAINT "YTT_SALE_CHK4" CHECK (LENGTH(DOB) = 14) ENABLE;
ALTER TABLE "YTT_RS"."YTT_TRANSFER" ADD CONSTRAINT "YTT_TRANSFER_CHK4" CHECK (LENGTH(DOB) = 14) ENABLE;
