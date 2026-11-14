ALTER TABLE SAR_PRINT_TYPE 
ADD (EMR_COLUMN_MAPPING VARCHAR2(4000) );

ALTER TABLE SAR_PRINT_TYPE 
ADD (DISABLE_PRINT_BY_KEY_CFG VARCHAR2(4000) );

COMMENT ON COLUMN SAR_PRINT_TYPE.EMR_COLUMN_MAPPING IS 'Chuoi json de mapping lay gia tri day sang EMR. Json co dang: [{"EmrColumn":"XXX","Key":"YYY"},{"EmrColumn":"XXX1","Key":"YYY1"}]';

COMMENT ON COLUMN SAR_PRINT_TYPE.DISABLE_PRINT_BY_KEY_CFG IS 'Chuoi json de cau hinh khong cho phep in dua vao gia tri cua key tren bieu in. Json co dang: [{"Key":"XXX","Value":"YYY","Message":"ABC"},{"Key":"XXX1","Value":"YYY1","Message":"ABC1"}]';

ALTER TABLE SAR_PRINT_TYPE 
ADD (GEN_SIGNATURE_BY_KEY_CFG VARCHAR2(4000) );

COMMENT ON COLUMN SAR_PRINT_TYPE.GEN_SIGNATURE_BY_KEY_CFG IS 'Chuoi json de cau hinh sinh key chu ky dua vao gia tri cua key tren bieu in. Json co dang [{"LoginnameKey":"XXX","SignatureKey":"YYY"},{"LoginnameKey":"XXX1","SignatureKey":"YYY1"}]';

ALTER TABLE SAR_PRINT_TYPE 
ADD (GEN_SIGNATURE_ENABLE NUMBER(2) );

COMMENT ON COLUMN SAR_PRINT_TYPE.GEN_SIGNATURE_ENABLE IS '1 - Enable tinh nang sinh key chu ky';
