ALTER TABLE SAR_PRINT_TYPE 
ADD (NUM_COPY_BY_KEY_CFG VARCHAR2(4000) );

COMMENT ON COLUMN SAR_PRINT_TYPE.NUM_COPY_BY_KEY_CFG IS 'Chuoi json de cau hinh so ban in dua vao gia tri cua key tren bieu in. Json co dang: [{"Key":"XXX","Value":"YYY","NumCopy":"ZZZ"},{"Key":"XXX1","Value":"YYY1","NumCopy":"ZZZ1"}]';
