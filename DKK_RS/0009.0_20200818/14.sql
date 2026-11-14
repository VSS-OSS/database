ALTER TABLE DKK_PAYLATER  
MODIFY (PAYMENT_TIME NUMBER(14) );

COMMENT ON COLUMN DKK_PAYLATER.PAYMENT_TIME IS 'Thoi gian thuc hien thanh toan. Duoc xac dinh la thoi diem cong thanh toan bao ket qua ve';
