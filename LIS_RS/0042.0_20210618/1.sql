ALTER TABLE LIS_SAMPLE 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

COMMENT ON COLUMN LIS_SAMPLE.IS_HAS_NOT_DAY_DOB IS '1: Khong co thong tin ngay thang, chi co thong tin nam sinh';
