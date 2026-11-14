--Khong thuc hien script nay


--Kiem tra loi du lieu (co trong chi tiet nhung ko co trong abstract)
--Neu dung thi so luong = 0
select count(1) from his_paty_alter_bhyt a where not exists (select 1 from his_patient_type_alter b where b.id = a.patient_type_alter_id);
select count(1) from his_paty_alter_ksk a where not exists (select 1 from his_patient_type_alter b where b.id = a.patient_type_alter_id);

--So luong his_paty_alter_bhyt
select count(1) from his_paty_alter_bhyt; --29502
select count(1) from his_paty_alter_ksk; --10
--29512
select count(1) from (select patient_type_alter_id from his_paty_alter_bhyt union select patient_type_alter_id from his_paty_alter_ksk); --29512
--Neu so luong bhyt + ksk = all thi nhay den (***)
--Neu so luong bhyt + ksk # all --> chung to co 2 du lieu bhyt & ksk co trung patient_type_alter_id --> thuc hien tim ra du lieu loi
--Hoac truong hop loi khac la trung patient_type_alter_id trong HIS_PATY_ALTER_BHYT
select distinct(patient_type_alter_id), count(1) from HIS_PATY_ALTER_BHYT a group by patient_type_alter_id having count(1) > 1;
select * from HIS_PATY_ALTER_BHYT where patient_type_alter_id = 63702;--kiem tra lai
delete from HIS_PATY_ALTER_BHYT where id = 54422;--xoa id nho hon, chi giu lai 1
--Check truong hop thu 1, neu tra ve null la ok
select a.patient_type_alter_id from his_paty_alter_bhyt a where exists (select 1 from his_paty_alter_ksk b where a.patient_type_alter_id = b.patient_type_alter_id);


--(***)
--So luong can xoa:5114
select (select count(1) from his_patient_type_alter) - (select count(1) from his_paty_alter_bhyt) - (select count(1) from his_paty_alter_ksk) from dual;
--So luong se xoa (phai = nhau):5114
select count(1) from (
select id from his_patient_type_alter 
minus
(
select patient_type_alter_id from his_paty_alter_bhyt
union
select patient_type_alter_id from his_paty_alter_ksk
));

--Quan trong: xoa du lieu ==> ko thuc hien lenh xoa nay vi se xoa het ca du lieu cua doi tuong vien phi. Script sai.
/*
delete from his_patient_type_alter x where exists (select 1 from (
select id from his_patient_type_alter 
minus
(
select id from his_patient_type_alter a where exists (select 1 from his_paty_alter_bhyt b where a.id = b.patient_type_alter_id)
union
select id from his_patient_type_alter a where exists (select 1 from his_paty_alter_ksk b where a.id = b.patient_type_alter_id)
)) t where x.id =t.id);
*/

--Chekc lai So luong can xoa phai = 0, ok thi commit
select (select count(1) from his_patient_type_alter) - (select count(1) from his_paty_alter_bhyt) - (select count(1) from his_paty_alter_ksk) from dual;

