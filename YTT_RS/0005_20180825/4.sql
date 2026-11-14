ALTER TABLE YTT_SALE 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE YTT_SALE RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

ALTER TABLE YTT_REVERT 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE YTT_REVERT RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

ALTER TABLE YTT_VOID 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE YTT_VOID RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

ALTER TABLE YTT_SALE RENAME COLUMN ENTERPRISE_RESULT_CODE TO BRANCH_RESULT_CODE;

ALTER TABLE YTT_SALE RENAME COLUMN ENTERPRISE_TOTAL_PRICE TO BRANCH_TOTAL_PRICE;

ALTER TABLE YTT_TRANSFER 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE YTT_TRANSFER RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

ALTER TABLE YTT_TRANSFER RENAME COLUMN ENTERPRISE_RESULT_CODE TO BRANCH_RESULT_CODE;

ALTER TABLE YTT_TRANSFER RENAME COLUMN ENTERPRISE_TOTAL_PRICE TO BRANCH_TOTAL_PRICE;

alter table YTT_REVERT modify (BRANCH_NAME invisible);
alter table YTT_REVERT modify (EXECUTE_ROOM_CODE invisible);
alter table YTT_REVERT modify (EXECUTE_ROOM_NAME invisible);
alter table YTT_REVERT modify (BRANCH_NAME visible);
alter table YTT_REVERT modify (EXECUTE_ROOM_CODE visible);
alter table YTT_REVERT modify (EXECUTE_ROOM_NAME visible);

alter table YTT_VOID modify (BRANCH_NAME invisible);
alter table YTT_VOID modify (EXECUTE_ROOM_CODE invisible);
alter table YTT_VOID modify (EXECUTE_ROOM_NAME invisible);
alter table YTT_VOID modify (BRANCH_NAME visible);
alter table YTT_VOID modify (EXECUTE_ROOM_CODE visible);
alter table YTT_VOID modify (EXECUTE_ROOM_NAME visible);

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

ALTER TABLE YTT_SALE  
MODIFY (PIN_CODE NULL);

