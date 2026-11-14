ALTER TABLE HIS_BRANCH 
ADD (SYS_MEDI_ORG_CODE VARCHAR2(2000) );

COMMENT ON COLUMN HIS_BRANCH.SYS_MEDI_ORG_CODE IS 'Khai bao cac ma KCB cua cac chi nhanh/co so khac cua cung benh vien, ngan cach bang dau phay';
