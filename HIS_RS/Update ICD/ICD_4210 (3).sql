update his_treatment a set a.old_icd_code = null, a.old_icd_main_text = null
where exists (select 1 from his_hein_approval b where a.id = b.treatment_id and b.execute_time >= 201800000000)
or not exists (select 1 from his_hein_approval b where a.id = b.treatment_id);

update his_service_req a set a.old_icd_code = null, a.old_icd_main_text = null
where exists (select 1 from his_hein_approval b where a.treatment_id = b.treatment_id and b.execute_time >= 201800000000)
or not exists (select 1 from his_hein_approval b where a.treatment_id = b.treatment_id);

update his_treatment a set a.icd_sub_code = ';' || a.icd_sub_code where a.icd_sub_code is not null and a.icd_sub_code not like ';%';
update his_treatment a set a.icd_sub_code = a.icd_sub_code || ';' where a.icd_sub_code is not null and a.icd_sub_code not like '%;';
update his_service_req a set a.icd_sub_code = ';' || a.icd_sub_code where a.icd_sub_code is not null and a.icd_sub_code not like ';%';
update his_service_req a set a.icd_sub_code = a.icd_sub_code || ';' where a.icd_sub_code is not null and a.icd_sub_code not like '%;';

COMMIT;