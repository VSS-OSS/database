ALTER TABLE HIS_ROOM 
DROP CONSTRAINT HIS_ROOM_FK5;

ALTER TABLE HIS_ROOM 
ADD (DEFAULT_DRUG_STORE_IDS VARCHAR2(100) );

COMMENT ON COLUMN HIS_ROOM.DEFAULT_DRUG_STORE_IDS IS 'Cac nha thuoc (kho kinh doanh) (medi_stock_id) mac dinh khi ke don tai phong nay. Gom cac medi_stock_id ngan cach boi dau phay';
