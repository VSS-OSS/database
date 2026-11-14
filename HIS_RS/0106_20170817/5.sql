--script cua tiencb nham update du lieu cho phieu xuat ban

update his_sale_exp_mest s
set s.patient_code = (select p.patient_code from v_his_prescription p where p.exp_mest_id = s.source_exp_mest_id),
s.treatment_code = (select p.treatment_code from v_his_prescription p where p.exp_mest_id = s.source_exp_mest_id)
where s.source_exp_mest_id is not null;