ALTER TABLE HIS_ICD_SERVICE 
ADD (MIN_DURATION NUMBER(19) );

COMMENT ON COLUMN HIS_ICD_SERVICE.MIN_DURATION IS 'Thoi gian toi thieu giua 2 lan chi dinh cho BN (tinh theo ngay)';
