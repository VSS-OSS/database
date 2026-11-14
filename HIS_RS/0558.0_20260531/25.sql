ALTER TABLE HIS_RS.HIS_EXP_MEST_BLTY_REQ ADD(TRANSFUSED_NUM NUMBER(10,0), ABNORMAL_NOTE NVARCHAR2(2000));

COMMENT ON COLUMN HIS_RS.HIS_EXP_MEST_BLTY_REQ.TRANSFUSED_NUM 
IS 'So lan benh nhan da tung duoc truyen loai mau cua dong nay';

COMMENT ON COLUMN HIS_RS.HIS_EXP_MEST_BLTY_REQ.ABNORMAL_NOTE 
IS 'Luu y bat thuong lien quan loai mau cua dong nay: phan ung, di ung, ghi chu lam sang';