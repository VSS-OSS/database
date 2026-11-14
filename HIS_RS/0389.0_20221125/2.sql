ALTER TABLE HIS_TREATMENT_TYPE 
ADD (TRANS_TIME_OUT_TIME_OPTION NUMBER(2) );

COMMENT ON COLUMN HIS_TREATMENT_TYPE.TRANS_TIME_OUT_TIME_OPTION IS '1-Canh bao neu thoi gian thanh toan < thoi gian ra vien; 2-Chan neu thoi gian thanh toan nho hon thoi gian ra vien';

ALTER TABLE HIS_ICD 
ADD (DO_NOT_USE_HEIN NUMBER(2) );

COMMENT ON COLUMN HIS_ICD.DO_NOT_USE_HEIN IS 'Khong su dung cho doi tuong BHYT';

