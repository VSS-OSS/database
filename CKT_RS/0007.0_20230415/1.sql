ALTER TABLE CKT_CASHIN 
ADD (COMMISION_STT_ID NUMBER(19) );

COMMENT ON COLUMN CKT_CASHIN.COMMISION_STT_ID IS '1 - can dong bo hoa hong sang vplus, 2 - da tao hoa hong sang vplus, 3 - da hoan thanh giao dich';



ALTER TABLE CKT_CASHIN 
ADD (RECEIVE_ACCOUNT_TYPE_CODE VARCHAR2(20) );


