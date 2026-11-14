ALTER TABLE HIS_MATERIAL_TYPE 
ADD (NO_EXP_MEST_TYPE_IDS VARCHAR2(100) );

COMMENT ON COLUMN HIS_MATERIAL_TYPE.NO_EXP_MEST_TYPE_IDS IS 'Chan xuat theo phieu, danh sach loai phieu xuat ngan cach nhau boi dau phay';
