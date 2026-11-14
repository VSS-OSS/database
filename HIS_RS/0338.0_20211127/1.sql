ALTER TABLE HIS_SERVICE_REQ 
ADD (IS_SUB_PRES NUMBER(2) );

COMMENT ON COLUMN HIS_SERVICE_REQ.IS_SUB_PRES IS '1: La don thuoc phu. Neu co thuoc ke trong kho thi chi mang tinh "goi y", chu khong chiem kha dung';
