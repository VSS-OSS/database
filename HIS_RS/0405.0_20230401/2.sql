ALTER TABLE HIS_SERVICE_REQ 
ADD (TRANS_REQ_ID NUMBER(19) );

INSERT INTO HIS_PAY_FORM (ID, PAY_FORM_CODE, PAY_FORM_NAME) VALUES (8, '08', 'Thanh toán QR');

ALTER TABLE HIS_TRANS_REQ 
ADD (TRANS_REQ_TYPE NUMBER(2) );

COMMENT ON COLUMN HIS_TRANS_REQ.TRANS_REQ_TYPE IS '1: Yeu cau thanh toan theo tung y lenh (co gan dich vu); 2:  Yeu cau thanh toan theo so tien con thieu (co gan voi dich vu); 3: Yeu cau thanh toan theo tong so tien con thieu (khong gan voi dich vu); 4: Yeu cau thanh toan theo phieu yeu cau tam ung';

ALTER TABLE HIS_DEPOSIT_REQ 
ADD (TRANS_REQ_ID NUMBER(19) );