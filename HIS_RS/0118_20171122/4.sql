--kiem tra xem co du lieu HIS_HEIN_SERVICE nhung khong co du lieu doi ung trong HIS_HEIN_SERVICE_BHYT --> xoa cac du lieu thua trong HIS_HEIN_SERVICE
select count(1) from HIS_HEIN_SERVICE a where not exists (select 1 from HIS_HEIN_SERVICE_BHYT b where a.id = b.HEIN_SERVICE_id); --neu perfect thi so lieu = 0
--neu so luong cau select tren > 0 thi kiem tra xem co ton tai du lieu tren bang gia bhyt (his_hein_service_price) hay khong. neu ton tai thi se phai xoa di
select count(1) from his_hein_service_price c where exists (select 1 from HIS_HEIN_SERVICE a where a.id = c.HEIN_SERVICE_ID and not exists (select 1 from HIS_HEIN_SERVICE_BHYT b where a.id = b.HEIN_SERVICE_id));

--neu so lieu tai cac cau select tren > 0 thi thuc hien cau lenh delete sau
delete from his_hein_service_price c where exists (select 1 from HIS_HEIN_SERVICE a where a.id = c.HEIN_SERVICE_ID and not exists (select 1 from HIS_HEIN_SERVICE_BHYT b where a.id = b.HEIN_SERVICE_id));
delete from HIS_HEIN_SERVICE a where not exists (select 1 from HIS_HEIN_SERVICE_BHYT b where a.id = b.HEIN_SERVICE_id); --so luong bi xoa = so luong cau select ben tren
commit;



update his_hein_service a set
HEIN_SERVICE_BHYT_CODE = (select HEIN_SERVICE_BHYT_CODE from his_hein_service_bhyt b where a.id = b.hein_service_id fetch first row only),
HEIN_SERVICE_BHYT_NAME = (select HEIN_SERVICE_BHYT_NAME from his_hein_service_bhyt b where a.id = b.hein_service_id fetch first row only),
HEIN_ORDER = (select HEIN_ORDER from his_hein_service_bhyt b where a.id = b.hein_service_id fetch first row only);

UPDATE HIS_SERVICE A 
SET A.HEIN_SERVICE_ID = (SELECT B.HEIN_SERVICE_ID FROM HIS_HEIN_SERVICE_BHYT B WHERE B.ID = A.HEIN_SERVICE_BHYT_ID fetch first rows only);

ALTER TABLE HIS_SERVICE 
DROP CONSTRAINT HIS_SERVICE_FK4;

ALTER TABLE HIS_SERVICE RENAME COLUMN HEIN_SERVICE_BHYT_ID TO HEIN_SERVICE_BHYT_ID__DELETE;


--kiem tra sau khi update
select count(1) from his_hein_service where HEIN_SERVICE_BHYT_CODE IS NULL OR
HEIN_SERVICE_BHYT_NAME IS NULL; --so luong phai = 0. Neu so luong > 0 thi lien he khoakn de duoc ho tro.
--neu so luong = 0 thi thuc hien tiep cac cau lenh sau


ALTER TABLE HIS_HEIN_SERVICE  
MODIFY (HEIN_SERVICE_BHYT_CODE NOT NULL);

ALTER TABLE HIS_HEIN_SERVICE  
MODIFY (HEIN_SERVICE_BHYT_NAME NOT NULL);

--BACKUP
CREATE TABLE HIS_HEIN_SERVICE_BHYT_BK AS SELECT * FROM HIS_HEIN_SERVICE_BHYT;
CREATE SEQUENCE HIS_HEIN_SERVICE_BHYT_BK_SEQ;

--DROP BANG HIS_HEIN_APPROVAL_BHYT
DROP TABLE HIS_HEIN_SERVICE_BHYT;
DROP SEQUENCE HIS_HEIN_SERVICE_BHYT_SEQ;