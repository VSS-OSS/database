--chay tay: xoa bang manu_imp_mest (nhap tu nha cung cap)

update his_imp_mest a set 
a.MOBA_EXP_MEST_ID = (select b.EXP_MEST_ID from his_moba_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.TDL_TREATMENT_ID = (select b.TDL_TREATMENT_ID from his_moba_imp_mest b where b.imp_mest_id = a.id fetch first row only);

--kiem tra lai, du lieu se > 0
select count(1) from his_imp_mest where MOBA_EXP_MEST_ID is not null;

drop table his_moba_imp_mest;
drop sequence his_moba_imp_mest_seq;

--drop luon 2 bang nhap khac
drop table HIS_INIT_IMP_MEST;
drop table HIS_INVE_IMP_MEST;
drop table HIS_OTHER_IMP_MEST;
drop sequence his_init_imp_mest_seq;
drop sequence HIS_INVE_IMP_MEST_seq;
drop sequence HIS_OTHER_IMP_MEST_seq;

--DROP BANG AGGR_IMP_MEST
update his_imp_mest set aggr_imp_mest_id__delete = aggr_imp_mest_id;

ALTER TABLE HIS_IMP_MEST 
DROP CONSTRAINT HIS_IMP_MEST_FK4;

update his_imp_mest set aggr_imp_mest_id = null;

ALTER TABLE HIS_IMP_MEST
ADD CONSTRAINT HIS_IMP_MEST_FK4 FOREIGN KEY
(
  AGGR_IMP_MEST_ID 
)
REFERENCES HIS_IMP_MEST
(
  ID 
)
ENABLE;

update his_imp_mest a set a.aggr_imp_mest_id = (select b.imp_mest_id from his_aggr_imp_mest b where b.id = a.aggr_imp_mest_id__delete);
--kiem tra lai
select count(1) from his_imp_mest where aggr_imp_mest_id is not null; --so luong > 0 neu da co tong hop
--neu ok thi xu ly xoa tiep

ALTER TABLE HIS_IMP_MEST 
DROP COLUMN AGGR_IMP_MEST_ID__DELETE;

drop table HIS_AGGR_IMP_MEST;
drop sequence HIS_AGGR_IMP_MEST_SEQ;

