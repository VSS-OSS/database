create table his_icd_bk as select * from his_icd;
create sequence his_icd_bk_seq;

ALTER TABLE HIS_TREATMENT 
ADD (OLD_ICD_CODE VARCHAR2(10) );

ALTER TABLE HIS_TREATMENT 
ADD (OLD_ICD_MAIN_TEXT VARCHAR2(500) );

ALTER TABLE HIS_TREATMENT 
ADD (ICD_SUB_CODE_BK VARCHAR2(500) );

ALTER TABLE HIS_SERVICE_REQ 
ADD (OLD_ICD_CODE VARCHAR2(10) );

ALTER TABLE HIS_SERVICE_REQ 
ADD (OLD_ICD_MAIN_TEXT VARCHAR2(500) );

ALTER TABLE HIS_SERVICE_REQ 
ADD (ICD_SUB_CODE_BK VARCHAR2(500) );

update his_treatment a set a.old_icd_code = (select b.icd_code from his_icd b where b.id = a.icd_id);
update his_treatment a set a.old_icd_main_text = a.icd_main_text where a.icd_main_text is not null;
update his_treatment a set a.old_icd_main_text = (select b.icd_name from his_icd b where b.id = a.icd_id)
where a.old_icd_main_text is null and a.icd_main_text is null;
update his_treatment a set a.icd_sub_code_bk = a.icd_sub_code;

update his_service_req a set a.old_icd_code = (select b.icd_code from his_icd b where b.id = a.icd_id);
update his_service_req a set a.old_icd_main_text = a.icd_main_text where a.icd_main_text is not null;
update his_service_req a set a.old_icd_main_text = (select b.icd_name from his_icd b where b.id = a.icd_id)
where a.old_icd_main_text is null and a.icd_main_text is null;
update his_service_req a set a.icd_sub_code_bk = a.icd_sub_code;

commit;



