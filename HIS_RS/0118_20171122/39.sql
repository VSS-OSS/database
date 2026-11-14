--chay tay: xoa bang xuat chuyen kho (chi tiet)

update his_exp_mest a set 
a.IMP_MEDI_STOCK_ID = (select b.IMP_MEDI_STOCK_ID from his_chms_exp_mest b where b.exp_mest_id = a.id fetch first row only);

--KIEM TRA LAI SO LUONG
SELECT COUNT(1) FROM HIS_EXP_MEST WHERE IMP_MEDI_STOCK_ID IS NOT NULL; -- SO LUONG SE > 0

drop table HIS_CHMS_EXP_MEST;
DROP SEQUENCE HIS_CHMS_EXP_MEST_SEQ;


--xoa bang xuat khoa phong
update his_exp_mest a set 
a.REQ_ROOM_ID = (select b.ROOM_ID from his_DEPA_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.REQ_DEPARTMENT_ID = (select b.DEPARTMENT_ID from his_DEPA_exp_mest b where b.exp_mest_id = a.id fetch first row only)
where exp_mest_type_id = 2;

drop table his_depa_exp_mest;
drop sequence his_depa_exp_mest_seq;