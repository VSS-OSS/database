ALTER TABLE HIS_TREATMENT_TYPE 
ADD (IS_NOT_ALLOW_UNPAUSE NUMBER(2) );

COMMENT ON COLUMN HIS_TREATMENT_TYPE.IS_NOT_ALLOW_UNPAUSE IS 'Khong cho phep mo ho so sau khi ket thuc neu khong phai la tai khoan quan tri';
