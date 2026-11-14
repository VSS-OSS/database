ALTER TABLE HIS_EMPLOYEE 
ADD (IS_SERVICE_REQ_EXAM NUMBER(2) );

COMMENT ON COLUMN HIS_EMPLOYEE.IS_SERVICE_REQ_EXAM IS 'Chi tinh luot kham ap dung voi cau hinh so yeu cau toi da cho phep xu ly trong ngay';
