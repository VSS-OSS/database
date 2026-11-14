update his_exp_mest a set a.exp_mest_stt_id = 2 
where a.exp_mest_stt_id = 4 and a.exp_mest_type_id = 12
and not exists (select 1 from his_exp_mest_blood b where b.exp_mest_id = a.id);

update his_exp_mest a set a.exp_mest_stt_id = 2 
where a.exp_mest_stt_id = 4 -- and a.exp_mest_type_id = 12
and exists (select 1 from his_exp_mest_blty_req c where c.exp_mest_id = a.id)
and not exists (select 1 from his_exp_mest_blood b where b.exp_mest_id = a.id);

create table his_exp_mest_blty_bk as select * from his_exp_mest_blty;

drop table his_exp_mest_blty;
drop sequence his_exp_mest_blty_seq;
create sequence his_exp_mest_blty_bk_seq;

