ALTER TABLE HIS_ROOM 
ADD (DEFAULT_EXPEND_MEDI_STOCK_ID NUMBER(19) );

COMMENT ON COLUMN HIS_ROOM.DEFAULT_EXPEND_MEDI_STOCK_ID IS 'Dung de tu dong ke tieu hao khi Pacs tra ket qua. NULL = Khong tu dong ke tieu hao';
