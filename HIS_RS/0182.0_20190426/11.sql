--chạy tay
update his_transaction a set a.sale_type_id = 1 where exists (select 1 from his_exp_mest b where b.bill_id = a.id);

alter table "HIS_RS"."HIS_TRANSACTION" disable  constraint "HIS_TRANSACTION_CHK4";

update his_transaction a set a.TREATMENT_ID = (select b.TDL_TREATMENT_ID from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_TREATMENT_CODE = (select b.TDL_TREATMENT_CODE from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_ID = (select b.TDL_PATIENT_ID from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_CODE = (select b.TDL_PATIENT_CODE from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_NAME = (select b.TDL_PATIENT_NAME from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_FIRST_NAME = (select b.TDL_PATIENT_FIRST_NAME from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_LAST_NAME = (select b.TDL_PATIENT_LAST_NAME from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_DOB = (select b.TDL_PATIENT_DOB from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_IS_HAS_NOT_DAY_DOB = (select b.TDL_PATIENT_IS_HAS_NOT_DAY_DOB from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_ADDRESS = (select b.TDL_PATIENT_ADDRESS from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_GENDER_ID = (select b.TDL_PATIENT_GENDER_ID from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;
update his_transaction a set a.TDL_PATIENT_GENDER_NAME = (select b.TDL_PATIENT_GENDER_NAME from his_exp_mest b where b.bill_id = a.id fetch first rows only) where a.sale_type_id = 1;


--bổ sung constraint
alter table "HIS_RS"."HIS_TRANSACTION" enable  constraint "HIS_TRANSACTION_CHK4";
--nếu constraint bị lỗi thì chạy câu lệnh update dữ liệu sau
update his_transaction a set a.TREATMENT_ID = (select b.id from his_treatment b where a.TDL_TREATMENT_CODE = b.treatment_code) where a.TDL_TREATMENT_CODE is not null and a.TREATMENT_ID is null;
--sau đó tạo lại constraint