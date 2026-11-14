ALTER TABLE XDT_SALE 
ADD (DOB NUMBER(14) );

ALTER TABLE XDT_SALE 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE XDT_SALE 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE XDT_SALE 
ADD (ADDRESS VARCHAR2(600) );

alter table XDT_SALE modify (BRANCH_CODE invisible);
alter table XDT_SALE modify (BRANCH_NAME invisible);
alter table XDT_SALE modify (SEND_ACCOUNT_CODE invisible);
alter table XDT_SALE modify (SEND_ACCOUNT_TYPE_NAME invisible);
alter table XDT_SALE modify (BANK_SEND_ACCOUNT_CODE invisible);
alter table XDT_SALE modify (RECEIVE_ACCOUNT_CODE invisible);
alter table XDT_SALE modify (RECEIVE_ACCOUNT_TYPE_NAME invisible);
alter table XDT_SALE modify (BANK_RECEIVE_ACCOUNT_CODE invisible);
alter table XDT_SALE modify (TOTAL_PRICE invisible);
alter table XDT_SALE modify (PRICE invisible);
alter table XDT_SALE modify (AMOUNT invisible);
alter table XDT_SALE modify (STATION_CODE invisible);
alter table XDT_SALE modify (CYLINDER_CODE invisible);
alter table XDT_SALE modify (GAS_TYPE invisible);
alter table XDT_SALE modify (CLIENT_TRACE invisible);

alter table XDT_SALE modify (BRANCH_CODE visible);
alter table XDT_SALE modify (BRANCH_NAME visible);
alter table XDT_SALE modify (SEND_ACCOUNT_CODE visible);
alter table XDT_SALE modify (SEND_ACCOUNT_TYPE_NAME visible);
alter table XDT_SALE modify (BANK_SEND_ACCOUNT_CODE visible);
alter table XDT_SALE modify (RECEIVE_ACCOUNT_CODE visible);
alter table XDT_SALE modify (RECEIVE_ACCOUNT_TYPE_NAME visible);
alter table XDT_SALE modify (BANK_RECEIVE_ACCOUNT_CODE visible);
alter table XDT_SALE modify (TOTAL_PRICE visible);
alter table XDT_SALE modify (PRICE visible);
alter table XDT_SALE modify (AMOUNT visible);
alter table XDT_SALE modify (STATION_CODE visible);
alter table XDT_SALE modify (CYLINDER_CODE visible);
alter table XDT_SALE modify (GAS_TYPE visible);
alter table XDT_SALE modify (CLIENT_TRACE visible);

ALTER TABLE "XDT_RS"."XDT_SALE" ADD CONSTRAINT "XDT_SALE_CHK4" CHECK (LENGTH(DOB) = 14) ENABLE;