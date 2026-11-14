ALTER TABLE HIS_EXP_MEST 
ADD (SUB_CODE_TYPE NUMBER(19) );

COMMENT ON COLUMN HIS_EXP_MEST.SUB_CODE_TYPE IS '1: Theo loai xuat va theo nam xuat. 2: Theo loai xuat, ngay xuat, khoa xuat';
