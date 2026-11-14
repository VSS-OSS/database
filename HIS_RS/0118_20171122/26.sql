--chay tay: xoa bang his_giba_imp_mest (co db nhung chua xay dung chuc nang --> k co du lieu)

--kiem tra
select count(1) from his_imp_mest where imp_mest_Type_id = 8; --so luong phai = 0, neu > 0 thi lien he khoa de dc ho tro
--neu so luong = 0 thi chay tiep cac cau lenh ben duoi

drop table his_giba_imp_mest;
drop sequence his_giba_imp_mest_seq;
drop view v_his_giba_imp_mest;

