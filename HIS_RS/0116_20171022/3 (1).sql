--chay tay

insert into his_sere_serv_ext(sere_serv_id, conclude, description, note)
select s.id, s.conclude, s.description, s.note
from his_sere_serv s where (s.conclude is not null or s.description is not null or s.note is not null)
and not exists (select 1 from his_sere_serv_ext ext where ext.sere_serv_id = s.id);

