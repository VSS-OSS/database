--Chạy tay
--update dữ liệu cho các cột mới

--chạy bằng account sda_rs: cấp lại quyền đọc
grant select on sda_commune to his_rs; --chạy bằng account sda_rs
grant select on sda_district to his_rs; --chạy bằng account sda_rs




--chạy bằng account his_rs để update dữ liệu cho trường mới (commune_code)
update his_patient a set a.commune_code = (select 1 from sda_rs.sda_commune b join sda_rs.sda_district c on b.district_id = c.id and c.district_code = c.district_code and a.commune_name = b.commune_name)
where a.commune_code is null and exists (select 1 from sda_rs.sda_commune d join sda_rs.sda_district e on d.district_id = e.id and e.district_code = a.district_code and a.commune_name = d.commune_name);


update his_treatment a set a.tdl_patient_commune_code = (select b.commune_code from his_patient b where b.id = a.patient_id)
where a.tdl_patient_commune_code is null and exists (select 1 from his_patient c where c.id = a.patient_id and c.commune_code is not null);

update his_service_req a set a.tdl_patient_commune_code = (select b.commune_code from his_patient b where b.id = a.tdl_patient_id)
where a.tdl_patient_commune_code is null and exists (select 1 from his_patient c where c.id = a.tdl_patient_id and c.commune_code is not null);

update his_transaction a set a.tdl_patient_commune_code = (select b.commune_code from his_patient b where b.id = a.tdl_patient_id)
where a.tdl_patient_commune_code is null and exists (select 1 from his_patient c where c.id = a.tdl_patient_id and c.commune_code is not null);





--chạy bằng account sda_rs: thu hồi lại quyền đọc
revoke select on sda_commune from his_rs; --chạy bằng account sda_rs
revoke select on sda_district from his_rs; --chạy bằng account sda_rs