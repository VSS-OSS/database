--CHAY TAY: xu ly xoa bang HIS_AGGR_EXP_MEST

update his_EXP_mest a set 
a.AGGR_USE_TIME = (select b.USE_TIME from his_AGGR_EXP_mest b where b.EXP_mest_id = a.id fetch first row only);

--xu ly FK de xoa bang AGGR_EXP_MEST
UPDATE HIS_EXP_MEST SET AGGR_EXP_MEST_ID__DELETE = AGGR_EXP_MEST_ID;

ALTER TABLE HIS_EXP_MEST 
DROP CONSTRAINT HIS_EXP_MEST_FK6;

update HIS_EXP_MEST set aggr_exp_mest_id = null;

ALTER TABLE HIS_EXP_MEST
ADD CONSTRAINT HIS_EXP_MEST_FK6 FOREIGN KEY
(
  AGGR_EXP_MEST_ID 
)
REFERENCES HIS_EXP_MEST
(
  ID 
)
ENABLE;

update HIS_EXP_MEST a set a.aggr_exp_mest_id = (select b.exp_mest_id from his_aggr_exp_mest b where b.id = a.aggr_exp_mest_id__delete);

--kiem tra du lieu 
select count(1) from HIS_EXP_MEST where aggr_exp_mest_id is not null; --so luong > 0 neu da co tong hop

ALTER TABLE HIS_EXP_MEST 
DROP COLUMN AGGR_EXP_MEST_ID__DELETE;

drop table HIS_AGGR_EXP_MEST;
drop sequence HIS_AGGR_EXP_MEST_SEQ;

