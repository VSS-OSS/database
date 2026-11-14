ALTER TABLE HIS_REGISTER_REQ 
ADD (IDENTITY_TYPE VARCHAR2(10) );

ALTER TABLE HIS_REGISTER_REQ 
ADD (IDENTITY_NUMBER VARCHAR2(20) );

ALTER TABLE HIS_REGISTER_REQ 
ADD (IDENTITY_JSON VARCHAR2(4000) );

COMMENT ON COLUMN HIS_REGISTER_REQ.IDENTITY_TYPE IS 'Loai dinh danh dung khi lay so: CCCD (quet QR the hoac nhap tay), VNEID (quet QR ung dung VNeID), BHYT (quet QR the hoac nhap tay ma the). NULL = so cap theo duong khong dinh danh';

COMMENT ON COLUMN HIS_REGISTER_REQ.IDENTITY_NUMBER IS 'So dinh danh tuong ung: so CCCD/CMND (9 hoac 12 so) hoac ma the BHYT (10/15/17 ky tu). La khoa dem du phong khi chua tra duoc ho so';

COMMENT ON COLUMN HIS_REGISTER_REQ.IDENTITY_JSON IS 'Chuoi JSON chuan hoa toan bo thong tin doc duoc tai buoc lay so (cau truc o muc 2.5). NULL khi lay so khong dinh danh';
