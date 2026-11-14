ALTER TABLE TMT_CASH_BANK 
ADD (CASH_TYPE NUMBER(19) );

COMMENT ON COLUMN TMT_CASH_BANK.CASH_TYPE IS 'null - the.desktop, 1 - the.mobile, 2 - mini game';
