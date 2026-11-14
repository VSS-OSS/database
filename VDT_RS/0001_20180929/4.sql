ALTER TABLE VDT_TRANSACTION
ADD CONSTRAINT VDT_TRANSACTION_FK1 FOREIGN KEY
(
  ACCOUNT_BOOK_ID 
)
REFERENCES VDT_ACCOUNT_BOOK
(
  ID 
)
ENABLE;

ALTER TABLE VDT_TRANSACTION 
ADD (PAY_FORM_ID NUMBER(19) NOT NULL);

CREATE INDEX VDT_TRANSACTION_INDEX5 ON VDT_TRANSACTION (PAY_FORM_ID);

COMMENT ON COLUMN VDT_TRANSACTION.PAY_FORM_ID IS '1-Tien mat; 2-Chuyen khoan';

alter table VDT_TRANSACTION modify (NUM_ORDER invisible);
alter table VDT_TRANSACTION modify (ACCOUNT_BOOK_ID invisible);
alter table VDT_TRANSACTION modify (TICKET_REQ_CODE invisible);
alter table VDT_TRANSACTION modify (TICKET_REQ_TYPE_CODE invisible);
alter table VDT_TRANSACTION modify (BRANCH_CODE invisible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_CODE invisible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_TIME invisible);
alter table VDT_TRANSACTION modify (TIG_VOID_CODE invisible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_CODE invisible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_NAME invisible);
alter table VDT_TRANSACTION modify (CASHIER_LOGINNAME invisible);
alter table VDT_TRANSACTION modify (CASHIER_USERNAME invisible);
alter table VDT_TRANSACTION modify (IS_CANCEL invisible);
alter table VDT_TRANSACTION modify (CANCEL_REASON invisible);
alter table VDT_TRANSACTION modify (CANCEL_TIME invisible);
alter table VDT_TRANSACTION modify (CANCEL_LOGINNAME invisible);
alter table VDT_TRANSACTION modify (CANCEL_USERNAME invisible);
alter table VDT_TRANSACTION modify (BUYER_NAME invisible);
alter table VDT_TRANSACTION modify (BUYER_MOBILE invisible);
alter table VDT_TRANSACTION modify (BUYER_EMAIL invisible);
alter table VDT_TRANSACTION modify (CARD_CODE invisible);
alter table VDT_TRANSACTION modify (DESCRIPTION invisible);


alter table VDT_TRANSACTION modify (ACCOUNT_BOOK_ID visible);
alter table VDT_TRANSACTION modify (NUM_ORDER visible);
alter table VDT_TRANSACTION modify (TICKET_REQ_CODE visible);
alter table VDT_TRANSACTION modify (TICKET_REQ_TYPE_CODE visible);
alter table VDT_TRANSACTION modify (BRANCH_CODE visible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_CODE visible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_TIME visible);
alter table VDT_TRANSACTION modify (TIG_VOID_CODE visible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_CODE visible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_NAME visible);
alter table VDT_TRANSACTION modify (CASHIER_LOGINNAME visible);
alter table VDT_TRANSACTION modify (CASHIER_USERNAME visible);
alter table VDT_TRANSACTION modify (IS_CANCEL visible);
alter table VDT_TRANSACTION modify (CANCEL_REASON visible);
alter table VDT_TRANSACTION modify (CANCEL_TIME visible);
alter table VDT_TRANSACTION modify (CANCEL_LOGINNAME visible);
alter table VDT_TRANSACTION modify (CANCEL_USERNAME visible);
alter table VDT_TRANSACTION modify (BUYER_NAME visible);
alter table VDT_TRANSACTION modify (BUYER_MOBILE visible);
alter table VDT_TRANSACTION modify (BUYER_EMAIL visible);
alter table VDT_TRANSACTION modify (CARD_CODE visible);
alter table VDT_TRANSACTION modify (DESCRIPTION visible);

COMMENT ON COLUMN VDT_TICKET.INVOICE_SYS IS 'He thong hoa don dien tu';

COMMENT ON COLUMN VDT_TICKET.INVOICE_CODE IS 'Ma hoa don dien tu';

COMMENT ON COLUMN VDT_TICKET.TICKET_TYPE_ID IS '1-Ve xe khach';

ALTER TABLE VDT_TRANSACTION 
ADD (TICKET_TYPE_ID NUMBER(19) );

COMMENT ON COLUMN VDT_TRANSACTION.TICKET_TYPE_ID IS '1-Ve xe khach';

ALTER TABLE VDT_TRANSACTION 
DROP CONSTRAINT VDT_TRANSACTION_UK3;

ALTER TABLE VDT_TRANSACTION
ADD CONSTRAINT VDT_TRANSACTION_UK3 UNIQUE 
(
  TICKET_TYPE_ID 
, TICKET_REQ_CODE 
)
ENABLE;

ALTER TABLE VDT_TRANSACTION 
DROP COLUMN TICKET_REQ_TYPE_CODE;

alter table VDT_TRANSACTION modify (BRANCH_CODE invisible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_CODE invisible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_TIME invisible);
alter table VDT_TRANSACTION modify (TIG_VOID_CODE invisible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_CODE invisible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_NAME invisible);
alter table VDT_TRANSACTION modify (CASHIER_LOGINNAME invisible);
alter table VDT_TRANSACTION modify (CASHIER_USERNAME invisible);
alter table VDT_TRANSACTION modify (IS_CANCEL invisible);
alter table VDT_TRANSACTION modify (CANCEL_REASON invisible);
alter table VDT_TRANSACTION modify (CANCEL_TIME invisible);
alter table VDT_TRANSACTION modify (CANCEL_LOGINNAME invisible);
alter table VDT_TRANSACTION modify (CANCEL_USERNAME invisible);
alter table VDT_TRANSACTION modify (BUYER_NAME invisible);
alter table VDT_TRANSACTION modify (BUYER_MOBILE invisible);
alter table VDT_TRANSACTION modify (BUYER_EMAIL invisible);
alter table VDT_TRANSACTION modify (CARD_CODE invisible);
alter table VDT_TRANSACTION modify (DESCRIPTION invisible);
alter table VDT_TRANSACTION modify (BRANCH_CODE visible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_CODE visible);
alter table VDT_TRANSACTION modify (TIG_TRANSACTION_TIME visible);
alter table VDT_TRANSACTION modify (TIG_VOID_CODE visible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_CODE visible);
alter table VDT_TRANSACTION modify (CASHIER_ROOM_NAME visible);
alter table VDT_TRANSACTION modify (CASHIER_LOGINNAME visible);
alter table VDT_TRANSACTION modify (CASHIER_USERNAME visible);
alter table VDT_TRANSACTION modify (IS_CANCEL visible);
alter table VDT_TRANSACTION modify (CANCEL_REASON visible);
alter table VDT_TRANSACTION modify (CANCEL_TIME visible);
alter table VDT_TRANSACTION modify (CANCEL_LOGINNAME visible);
alter table VDT_TRANSACTION modify (CANCEL_USERNAME visible);
alter table VDT_TRANSACTION modify (BUYER_NAME visible);
alter table VDT_TRANSACTION modify (BUYER_MOBILE visible);
alter table VDT_TRANSACTION modify (BUYER_EMAIL visible);
alter table VDT_TRANSACTION modify (CARD_CODE visible);
alter table VDT_TRANSACTION modify (DESCRIPTION visible);

ALTER TABLE VDT_TRANSACTION  
MODIFY (TICKET_TYPE_ID NOT NULL);

ALTER TABLE VDT_TICKET 
DROP COLUMN TDL_TICKET_REQ_TYPE_CODE;

ALTER TABLE VDT_TICKET RENAME COLUMN TICKET_TYPE_ID TO TDL_TICKET_TYPE_ID;

ALTER TABLE VDT_PRINT 
ADD (TICKET_ID NUMBER(19) NOT NULL);

ALTER TABLE VDT_PRINT  
MODIFY (CONTENT NOT NULL);

CREATE INDEX VDT_PRINT_INDEX1 ON VDT_PRINT (TICKET_ID);

ALTER TABLE VDT_PRINT
ADD CONSTRAINT VDT_PRINT_UK1 UNIQUE 
(
  TICKET_ID 
)
ENABLE;

ALTER TABLE VDT_PRINT
ADD CONSTRAINT VDT_PRINT_FK1 FOREIGN KEY
(
  TICKET_ID 
)
REFERENCES VDT_TICKET
(
  ID 
)
ENABLE;

ALTER TABLE VDT_TICKET 
DROP CONSTRAINT VDT_TICKET_FK2;

ALTER TABLE VDT_TICKET 
DROP COLUMN PRINT_ID;

