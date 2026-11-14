ALTER TABLE HIS_RECEPTION_ROOM 
ADD (PATIENT_TYPE_IDS VARCHAR2(50) );

COMMENT ON COLUMN HIS_RECEPTION_ROOM.PATIENT_TYPE_IDS IS 'Cac doi tuong BN cho phep tiep don. Neu khong khai bao duoc hieu la cho phep toan bo. (Danh sach ID ngan cach boi dau ,)';
