--chay tay: xoa bang chms_imp_mest (nhap chuyen kho)

update his_imp_mest a set a.exp_mest_id = (select b.exp_mest_id from his_chms_imp_mest b where b.imp_mest_id = a.id fetch first row only);

--kiem tra lai, du lieu se > 0
select count(1) from his_imp_mest where exp_mest_id is not null;

drop table his_chms_imp_mest;
drop sequence his_chms_imp_mest_seq;
