ALTER TABLE SAR_PRINT_TYPE_CFG 
ADD (CAPTION VARCHAR2(100) );

ALTER TABLE SAR_PRINT_TYPE_CFG  
MODIFY (CONTROL_PATH NOT NULL);

COMMENT ON COLUMN SAR_PRINT_TYPE_CFG.CAPTION IS 'N?u có d? li?u thì l?y gán tiêu ?? nút, không có d? li?u thì l?y tên bi?u in gán cho tiêu ?? nút';
