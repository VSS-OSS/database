ALTER TABLE HIS_ICD_GROUP 
ADD (CHECK_SAME_ICD_GROUP NUMBER(2) );

COMMENT ON COLUMN HIS_ICD_GROUP.CHECK_SAME_ICD_GROUP IS 'Kiem tra chan doan neu cung nhom voi ma benh da dung trong dot dieu tri';
