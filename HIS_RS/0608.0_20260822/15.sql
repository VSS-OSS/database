ALTER TABLE HIS_RS.HIS_EXP_MEST_BLTY_REQ
  ADD (DOSAGE NVARCHAR2(500));

ALTER TABLE HIS_RS.HIS_EXP_MEST_BLTY_REQ
  ADD (TUTORIAL NVARCHAR2(1000));

COMMENT ON COLUMN HIS_RS.HIS_EXP_MEST_BLTY_REQ.DOSAGE
  IS 'Lieu dung cua dong che pham mau nay (text tu do, nhap tren man Ke don mau)';

COMMENT ON COLUMN HIS_RS.HIS_EXP_MEST_BLTY_REQ.TUTORIAL
  IS 'Cach dung cua dong che pham mau nay (text tu do, nhap tren man Ke don mau)';







