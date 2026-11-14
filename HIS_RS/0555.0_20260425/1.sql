ALTER TABLE HIS_PATIENT_CLASSIFY 
ADD (IS_EMERGENCY NUMBER(1) );

COMMENT ON COLUMN HIS_PATIENT_CLASSIFY.IS_EMERGENCY IS '1: dung de cap cuu ( hien thi o Xu ly kham cap cuu). NULL/0: dung chung(Không hien thi o cap cuu)';
