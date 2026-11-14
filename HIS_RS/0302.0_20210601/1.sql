ALTER TABLE HIS_EXP_MEST 
ADD (HAS_NOT_PRES NUMBER(2) );

COMMENT ON COLUMN HIS_EXP_MEST.HAS_NOT_PRES IS '1-Co ton tai thuoc ko phai do BS ke cho BN (thuoc lam tron)';
