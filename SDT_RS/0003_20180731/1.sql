ALTER TABLE SDT_REQUEST RENAME COLUMN ENTERPRISE_CODE TO BRANCH_CODE;

ALTER TABLE SDT_REQUEST RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

ALTER TABLE SDT_REQUEST  
MODIFY (BRANCH_CODE VARCHAR2(6 BYTE) );

ALTER TABLE SDT_SALE 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE SDT_SALE RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

COMMENT ON COLUMN SDT_SALE.BRANCH_NAME IS '';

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

ALTER TABLE SDT_VOID 
DROP COLUMN ENTERPRISE_CODE;

ALTER TABLE SDT_VOID RENAME COLUMN ENTERPRISE_NAME TO BRANCH_NAME;

alter table SDT_VOID modify (BRANCH_NAME invisible);
alter table SDT_VOID modify (SYNC_TIG_TYPE_ID invisible);
alter table SDT_VOID modify (TERMINAL_CODE invisible);
alter table SDT_VOID modify (BRANCH_NAME visible);
alter table SDT_VOID modify (SYNC_TIG_TYPE_ID visible);
alter table SDT_VOID modify (TERMINAL_CODE visible);

