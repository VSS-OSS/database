ALTER TABLE HIS_PATIENT_TYPE_ALTER 
ADD (HEIN_CARD_TO_TIME_TMP NUMBER(14) );

COMMENT ON COLUMN HIS_PATIENT_TYPE_ALTER.HEIN_CARD_TO_TIME_TMP IS 'Han the de luu lai trong truong hop cap nhat lai han the cho the tam (the TE)';
