-- 1) HIS_KSK_UNDER_EIGHTEEN : "san khoa khong binh thuong" (danh sach ma, phan cach ";")
ALTER TABLE HIS_KSK_UNDER_EIGHTEEN ADD (OBSTETRIC_ABNORMAL_CODES NUMBER(2,0));
COMMENT ON COLUMN HIS_KSK_UNDER_EIGHTEEN.OBSTETRIC_ABNORMAL_CODES IS
  'San khoa khong binh thuong (danh sach ma, phan cach dau ;): 1=De thieu thang; 2=De thua can; 3=De co can thiep; 4=De ngat; 5=Me bi benh trong thoi ky mang thai';

-- 2) HIS_KSK_UNDER_SIX : "chuyen co so kham chua benh" (0/1)
ALTER TABLE HIS_KSK_UNDER_SIX ADD (IS_TRANSFER_MEDI_ORG NUMBER(2,0));
COMMENT ON COLUMN HIS_KSK_UNDER_SIX.IS_TRANSFER_MEDI_ORG IS
  'Chuyen co so kham chua benh: 0=Khong; 1=Co';