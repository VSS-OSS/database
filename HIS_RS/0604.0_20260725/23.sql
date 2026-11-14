ALTER TABLE HIS_SERVICE_REQ 
ADD (ELECTRONIC_EXP_MEST_CODE VARCHAR2(50) );

COMMENT ON COLUMN HIS_SERVICE_REQ.ELECTRONIC_EXP_MEST_CODE IS 'Ma don thuoc dien tu dung de lien thong/tra cuu tren cong don thuoc quoc gia';
