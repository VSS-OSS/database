--chay tay script sau: xu ly xoa bang cap cuu

--kiem tra so luong
select count(1) from his_emergency; --(1)
select count(1) from his_emergency where EMERGENCY_WTIME_ID is not null; --(2)

--thuc hien update
update his_treatment a set a.is_emergency = 1 where exists (select 1 from his_EMERGENCY b where b.treatment_id = a.id); --so luong update perfect se = (1)
update his_treatment a set a.EMERGENCY_WTIME_ID = (select b.EMERGENCY_WTIME_ID from his_EMERGENCY b where b.treatment_id = a.id fetch first row only);

--kiem tra du lieu update EMERGENCY_WTIME_ID
select count(1) from his_treatment where EMERGENCY_WTIME_ID is not null; --so luong update perfect se = (2)


--backup
create table his_emergency_bk as select * from his_emergency;
create sequence his_emergency_bk_seq;

--drop bang cap cuu
drop table his_emergency;
drop view "HIS_RS"."V_HIS_EMERGENCY";