ALTER TABLE HIS_MATERIAL_TYPE 
ADD (IS_REQUIRE_TIME_VALIDATE NUMBER(1) );

COMMENT ON COLUMN HIS_MATERIAL_TYPE.IS_REQUIRE_TIME_VALIDATE IS 'Cau hinh: 1 - y lenh chua vat tu nay phai validate thoi gian voi uy lenh PT cha';
