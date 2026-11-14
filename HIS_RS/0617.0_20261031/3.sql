ALTER TABLE HIS_RECEPTION_ROOM
ADD (NUM_ORDER_RANGE_CODE VARCHAR2(20), NUM_ORDER_FROM NUMBER(19));

COMMENT ON COLUMN HIS_RECEPTION_ROOM.NUM_ORDER_RANGE_CODE IS 'Ma dai so thu tu tiep don. Cac phong tiep don cung ma dung chung mot dai so thu tu tiep don, de trong thi phong dung dai so rieng cua phong';

COMMENT ON COLUMN HIS_RECEPTION_ROOM.NUM_ORDER_FROM IS 'So bat dau cua dai so thu tu tiep don trong moi ngay, lon hon hoac bang 1, de trong tinh la 1. Cac phong cung ma dai so dung chung mot so bat dau';
