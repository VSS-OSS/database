ALTER TABLE SAR_PRINT_TYPE 
ADD (GEN_SIGNER_BY_KEY_CFG VARCHAR2(4000) );

COMMENT ON COLUMN SAR_PRINT_TYPE.GEN_SIGNER_BY_KEY_CFG IS 'Chuoi json de cau hinh thiet lap nguoi ky dua vao gia tri cua key tren bieu in. Json co dang [{"Key":"XXX","Num":YYY},{"Key":"XXX1","Num":YYY1}]';
