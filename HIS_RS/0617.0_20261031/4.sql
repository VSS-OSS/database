ALTER TABLE HIS_TREATMENT
ADD (RECEPTION_NUM_ORDER NUMBER(19), RECEPTION_ROOM_ID NUMBER(19), RECEPTION_RANGE_CODE VARCHAR2(20));

COMMENT ON COLUMN HIS_TREATMENT.RECEPTION_NUM_ORDER IS 'So thu tu tiep don, cap khi luu tiep don theo dai so cua phong tiep don (PKG_RECEPTION_NUM_ORDER.PRO_ISSUE). De trong voi ho so khong duoc cap so';

COMMENT ON COLUMN HIS_TREATMENT.RECEPTION_ROOM_ID IS 'Phong tiep don da cap so thu tu tiep don (HIS_ROOM.ID, ROOM_ID cua HIS_RECEPTION_ROOM)';

COMMENT ON COLUMN HIS_TREATMENT.RECEPTION_RANGE_CODE IS 'Ma dai so dung khi cap so thu tu tiep don (NUM_ORDER_RANGE_CODE cua phong tiep don luc cap). De trong khi phong dung dai so rieng';
