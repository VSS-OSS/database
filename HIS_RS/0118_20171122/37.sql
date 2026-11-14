--chay tay: xoa bang other_exp_mest

update his_exp_mest a set a.exp_mest_reason_id = (select b.exp_mest_reason_id from his_other_exp_mest b where b.exp_mest_id = a.id fetch first row only);

drop table his_other_exp_mest;
drop sequence his_other_exp_mest_seq;