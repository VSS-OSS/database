--CHAY TAY: xu ly xoa bang HIS_MANU_EXP_MEST

update his_EXP_mest a set 
a.SUPPLIER_ID = (select b.SUPPLIER_ID from HIS_MANU_EXP_MEST b where b.EXP_mest_id = a.id fetch first row only),
a.MANU_IMP_MEST_ID = (select b.IMP_MEST_ID from HIS_MANU_EXP_MEST b where b.EXP_mest_id = a.id fetch first row only);

--kiem tra du lieu sau khi update 
select count(1) from his_EXP_mest where  SUPPLIER_ID is not null; --so luong > 0 neu da co phieu tra

drop table HIS_MANU_EXP_MEST;
drop sequence HIS_MANU_EXP_MEST_SEQ;