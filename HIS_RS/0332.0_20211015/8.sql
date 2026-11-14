ALTER TABLE HIS_PATIENT_TYPE 
ADD (IS_NOT_CHECK_FEE_WHEN_EXP_PRES NUMBER(2) );

COMMENT ON COLUMN HIS_PATIENT_TYPE.IS_NOT_CHECK_FEE_WHEN_EXP_PRES IS '1: Khong kiem tra vien phi khi duyet/xuat don (trong truong hop co bat cau hinh kiem tra vien phi voi don phong kham)';
