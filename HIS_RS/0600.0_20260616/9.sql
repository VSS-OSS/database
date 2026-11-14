--------------------------------------------------------
--  Nang cap Database HIS_RS
--  vCong47527 - KSK dinh ky tre em duoi 06 tuoi (QD 1675/QD-BYT)
--  vCong47503 - Tich hop chon Ma ICD-10 tai phan ket luan KSK
--  Ngay: 2026-06-12
--------------------------------------------------------

--========================================================
-- PHAN 1 (vCong47527): Them cot Ket luan suc khoe vao HIS_KSK_GENERAL
--========================================================

ALTER TABLE HIS_KSK_GENERAL
ADD (HEALTH_CONCLUSION_TYPE NUMBER(2, 0) );

COMMENT ON COLUMN HIS_KSK_GENERAL.HEALTH_CONCLUSION_TYPE IS 'Ket luan suc khoe (KSK tre duoi 6 tuoi): 1=Binh thuong, 2=Co nguy co mac lao, 3=Co van de ve suc khoe';


--========================================================
-- PHAN 2 (vCong47503): Them cot Ket luan theo benh ICD-10 vao HIS_KSK_GENERAL
--========================================================

ALTER TABLE HIS_KSK_GENERAL
ADD (CONCLUSION_ICD_TYPE NUMBER(2, 0) );

ALTER TABLE HIS_KSK_GENERAL
ADD (CONCLUSION_ICD_CODE VARCHAR2(2000 BYTE) );

ALTER TABLE HIS_KSK_GENERAL
ADD (CONCLUSION_ICD_NAME VARCHAR2(4000 BYTE) );

COMMENT ON COLUMN HIS_KSK_GENERAL.CONCLUSION_ICD_TYPE IS 'Loai ket luan ICD (chon 1): 1=Chua phat hien bat thuong, 2=Chan doan so bo, 3=Chan doan xac dinh';
COMMENT ON COLUMN HIS_KSK_GENERAL.CONCLUSION_ICD_CODE IS 'Ma benh ket luan - nhieu ma ICD ghep bang dau ;';
COMMENT ON COLUMN HIS_KSK_GENERAL.CONCLUSION_ICD_NAME IS 'Ten benh ket luan - ghep bang dau ;';

