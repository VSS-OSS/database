ALTER TABLE HIS_SERE_SERV 
ADD (PAYMENT_NOTE VARCHAR2(2000) );

COMMENT ON COLUMN HIS_SERE_SERV.PAYMENT_NOTE IS 'Ghi chu thanh toan theo tung dich vu(do Sale nhap, thu ngan tham khao). Khong tinh tien';
