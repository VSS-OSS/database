--chay tay: xoa ban sale_exp_mest

update his_exp_mest a set 
a.TDL_PATIENT_ID = (select b.PATIENT_ID from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.CLIENT_NAME = (select b.CLIENT_NAME from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.DISCOUNT = (select b.DISCOUNT from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.PRESCRIPTION_ID = (select b.SOURCE_EXP_MEST_ID from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.TDL_TREATMENT_ID = (select c.id from his_treatment c where c.treatment_code = (select b.treatment_code from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only)),
a.SALE_PATIENT_TYPE_ID = (select b.PATIENT_TYPE_ID from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.CLIENT_DOB = (select b.CLIENT_DOB from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.CLIENT_GENDER_ID = (select b.CLIENT_GENDER_ID from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.CLIENT_ADDRESS = (select b.CLIENT_ADDRESS from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only),
a.BILL_ID = (select b.BILL_ID from his_sale_exp_mest b where b.exp_mest_id = a.id fetch first row only)
where a.exp_mest_type_id = 8;

--kiem tra sau khi update
select count(1) from his_exp_mest where exp_mest_type_id = 8 and tdl_treatment_id is not null; --so luong > 0

drop table his_sale_exp_mest;
DROP SEQUENCE his_sale_exp_mest_SEQ;

--cap nhat tuong tu cho don thuoc
update his_exp_mest a set 
a.TDL_PATIENT_ID = (select b.TDL_PATIENT_ID from his_service_req b where a.service_req_id = b.id fetch first row only),
a.TDL_TREATMENT_ID =(select b.TREATMENT_ID from his_service_req b where a.service_req_id = b.id fetch first row only)
where a.exp_mest_type_id = 1;