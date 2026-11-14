ALTER TABLE HIS_TREATMENT 
ADD (IS_OLD_TEMP_BED NUMBER(2) );

COMMENT ON COLUMN HIS_TREATMENT.IS_OLD_TEMP_BED IS '1: De danh dau cac ho so chay theo co che "giuong tam" cu';
