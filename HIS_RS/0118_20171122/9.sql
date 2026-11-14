--chay tay: xu ly bang tran_pati

--so luong chuyen di can xu ly
select count(1) from his_tran_pati where tran_pati_type_id = 2;

--BO SUNG (KHI CHAY TREN DB RELEASE)
alter trigger "HIS_RS"."HIS_TREATMENT_5" disable;

update his_treatment a set
a.TRAN_PATI_FORM_ID = (select b.TRAN_PATI_FORM_ID from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.TRAN_PATI_REASON_ID = (select b.TRAN_PATI_REASON_ID from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.CLINICAL_NOTE = (select trim(lpad(b.CLINICAL_NOTE,500)) from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.SUBCLINICAL_RESULT = (select trim(lpad(b.SUBCLINICAL_RESULT,500)) from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.TREATMENT_DIRECTION = (select trim(lpad(b.TREATMENT_DIRECTION,200)) from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.TREATMENT_METHOD = (select trim(lpad(b.TREATMENT_METHOD,200)) from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.PATIENT_CONDITION = (select trim(lpad(b.PATIENT_CONDITION,200)) from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.TRANSPORT_VEHICLE = (select trim(lpad(b.TRANSPORT_VEHICLE,50)) from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.TRANSPORTER = (select trim(lpad(b.TRANSPORTER,50)) from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.MEDI_ORG_CODE = (select b.MEDI_ORG_CODE from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.MEDI_ORG_NAME = (select b.MEDI_ORG_NAME from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only),
a.OUT_CODE = (select b.OUT_CODE from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=2 fetch first row only);

--so luong chuyen den can xu ly 
select count(1) from his_tran_pati where tran_pati_type_id = 1;

update his_treatment a set
a.TRANSFER_IN_MEDI_ORG_CODE = (select b.MEDI_ORG_CODE from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only),
a.TRANSFER_IN_MEDI_ORG_NAME = (select b.MEDI_ORG_NAME from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only),
a.TRANSFER_IN_FORM_ID = (select b.TRAN_PATI_FORM_ID from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only),
a.TRANSFER_IN_REASON_ID = (select b.TRAN_PATI_REASON_ID from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only),
a.TRANSFER_IN_CODE = (select b.IN_CODE from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only),
a.TRANSFER_IN_ICD_ID = (select b.ICD_ID from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only),
a.TRANSFER_IN_ICD_MAIN_TEXT = (select b.ICD_MAIN_TEXT from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only),
a.TRANSFER_IN_CMKT = (select b.CMKT from his_tran_pati b where a.id = b.treatment_id and b.tran_pati_type_id=1 fetch first row only);

--BO SUNG (KHI CHAY TREN DB RELEASE)
alter trigger "HIS_RS"."HIS_TREATMENT_5" ENable;

--BACKUP
CREATE TABLE his_tran_pati_bk AS SELECT * FROM his_tran_pati;
CREATE SEQUENCE his_tran_pati_bk_SEQ;

--DROP BANG HIS_HEIN_APPROVAL_BHYT
DROP TABLE his_tran_pati;
DROP SEQUENCE his_tran_pati_SEQ;
DROP SEQUENCE his_tran_pati_SEQ_5;
DROP TABLE HIS_TRAN_PATI_TYPE;
DROP SEQUENCE HIS_TRAN_PATI_TYPE_SEQ;