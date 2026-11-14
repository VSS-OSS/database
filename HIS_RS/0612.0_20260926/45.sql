ALTER TABLE HIS_SERE_SERV_EXT ADD (PACS_BEGIN_TIME NUMBER(14,0) );
COMMENT ON COLUMN HIS_SERE_SERV_EXT.PACS_BEGIN_TIME IS 'Thoi gian bat dau thuc hien do PACS gui ve (OBR.7 ban tin ORU^R01), dinh dang yyyyMMddHHmmss. Chi ghi tu ban tin PACS, nguoi dung khong nhap tay. Tach biet voi BEGIN_TIME/END_TIME';
