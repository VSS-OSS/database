ALTER TABLE HIS_TREATMENT_TYPE 
ADD (FEE_DEBT_OPTION NUMBER(2) );

COMMENT ON COLUMN HIS_TREATMENT_TYPE.FEE_DEBT_OPTION IS 'Tuy chon ket thuc dieu tri khi so tien can nop them > 0: 1: Canh bao; 2: Chan';
