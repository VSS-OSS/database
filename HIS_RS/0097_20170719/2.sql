--CHAY TUNG CAU LENH VA CO KIEM TRA

ALTER TABLE HIS_SERVICE_REQ 
ADD (TDL_TREATMENT_CODE VARCHAR2(12) );

--CAP NHAT TREATMENT_CODE VAO TRUONG TDL_TREATMENT_CODE TRONG BANG SERVICE_REQ
update his_service_req a set a.tdl_treatment_code = (select treatment_code from his_treatment b where a.treatment_id= b.id) where tdl_treatment_code is null;

select count(1) from his_service_req where tdl_treatment_code is null; --CAU LENH NAY PHAI TRA VE GIA TRI = 0

COMMIT;