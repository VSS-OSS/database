ALTER TABLE HIS_HEIN_PATIENT_TYPE ADD (HEIN_MEDI_ORG_CODES VARCHAR2(4000 BYTE));

COMMENT ON COLUMN HIS_HEIN_PATIENT_TYPE.HEIN_MEDI_ORG_CODES IS 'Danh sach ma co so KCB ban dau ap dung, phan tach dau ;. Gia tri * = ap dung moi co so (Chon tat ca). NULL/rong = khong xet tieu chi nay';