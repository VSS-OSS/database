ALTER TABLE HIS_PATIENT_TYPE_ALTER 
ADD (IS_CREATED_BY_EMERGENCY NUMBER(2) );

COMMENT ON COLUMN HIS_PATIENT_TYPE_ALTER.IS_CREATED_BY_EMERGENCY IS 'Dong dien dieu tri do quy tac luu Cap cuu tu N gio sinh tu dong. 1 = do quy tac Cap cuu sinh; null = sinh theo luong thong thuong';
