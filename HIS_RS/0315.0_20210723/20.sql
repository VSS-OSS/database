ALTER TABLE HIS_PATIENT_TYPE 
ADD (IS_CHECK_FEE_WHEN_PRES NUMBER(2) );

COMMENT ON COLUMN HIS_PATIENT_TYPE.IS_CHECK_FEE_WHEN_ASSIGN IS '1: Khong cho phep chi dinh neu dang thieu tien (chi ap dung voi BN ngoai tru)';

COMMENT ON COLUMN HIS_PATIENT_TYPE.IS_CHECK_FEE_WHEN_PRES IS '1: Khong cho phep ke don neu dang no vien phi  (chi ap dung voi BN ngoai tru)';
