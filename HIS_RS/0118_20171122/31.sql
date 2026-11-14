--chay tay: xoa bang manu_imp_mest (nhap tu nha cung cap)

update his_imp_mest a set 
a.SUPPLIER_ID = (select b.SUPPLIER_ID from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.DOCUMENT_NUMBER = (select b.DOCUMENT_NUMBER from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.DOCUMENT_DATE = (select b.DOCUMENT_DATE from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.DELIVERER = (select b.DELIVERER from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.DISCOUNT_RATIO = (select b.DISCOUNT_RATIO from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.DISCOUNT = (select b.DISCOUNT from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.BID_ID = (select b.BID_ID from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only),
a.DOCUMENT_PRICE = (select b.DOCUMENT_PRICE from his_manu_imp_mest b where b.imp_mest_id = a.id fetch first row only);

--kiem tra lai, du lieu se > 0
select count(1) from his_imp_mest where SUPPLIER_ID is not null;

--backup tam bang manu_exp_mest nham drop bang manu_imp_mest
update his_manu_exp_mest a set a.IMP_MEST_ID = (select b.IMP_MEST_ID from his_manu_imp_mest b where b.id = a.manu_IMP_MEST_ID fetch first row only);
--kiem tra lai sau khi update
select count(1) from his_manu_exp_mest where IMP_MEST_ID is null;--so luong phai = 0, neu #0 thi kiem tra lai
--neu so luong = 0 thi drop cot manu_imp_mest_id
ALTER TABLE HIS_MANU_EXP_MEST 
DROP CONSTRAINT HIS_MANU_EXP_MEST_FK3;

ALTER TABLE HIS_MANU_EXP_MEST 
DROP COLUMN MANU_IMP_MEST_ID;


--sau khi xu ly manu_exp_mest xong thi tien hanh drop manu_imp_mest

drop table his_manu_imp_mest;
drop sequence his_manu_imp_mest_seq;


