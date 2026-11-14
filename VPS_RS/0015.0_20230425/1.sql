ALTER TABLE VPS_PAYMENT 
ADD (CONFIRM_STT_ID NUMBER(19) );

COMMENT ON COLUMN VPS_PAYMENT.CONFIRM_STT_ID IS '1 - Can xu ly coirm, 2 - xu ly confirm thanh cong, 3 - xu ly confirm that bai';
