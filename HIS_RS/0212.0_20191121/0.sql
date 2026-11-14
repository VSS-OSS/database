WHENEVER SQLERROR EXIT FAILURE

ALTER TABLE HIS_SERVICE_REQ 
ADD (PRES_GROUP NUMBER(19) );

COMMENT ON COLUMN HIS_SERVICE_REQ.PRES_GROUP IS 'Co gia tri neu cau hinh tach don theo nhom. 1: Gay nghien, 2: Huong than, 3: san pham ho tro (thuc pham chuc nang + vat tu), 4: Thuoc thuong';
