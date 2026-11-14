ALTER TABLE SDA_NOTIFY 
ADD (RECEIVER_LOGINNAMES VARCHAR2(4000) );

ALTER TABLE SDA_NOTIFY 
ADD (RECEIVER_DEPARTMENT_CODES VARCHAR2(4000) );

COMMENT ON COLUMN SDA_NOTIFY.RECEIVER_LOGINNAMES IS 'danh sach cac tai khoan gui thong bao den, cho phep gui den nhieu nguoi, phan tach bang dau ‘,’';

COMMENT ON COLUMN SDA_NOTIFY.RECEIVER_DEPARTMENT_CODES IS 'danh sach cac khoa muon gui thong bao den, phan tach bang dau ‘,’';