--CHAY TAY: CAP NHAT THONG TIN RA VIEN - HEN KHAM

--BO SUNG (LOI KHI CHAY DB RELEASE)
alter trigger "HIS_RS"."HIS_TREATMENT_5" disable;
alter trigger "HIS_RS"."HIS_TREATMENT_8" disable;

update his_treatment a set
a.ADVISE = (select b.ADVISE from his_TREATMENT_OUT b where a.id = b.treatment_id AND B.ADVISE IS NOT NULL AND LENGTH(B.ADVISE) <= 500 fetch first row only),
a.TREATMENT_METHOD = (select b.TREATMENT_METHOD from his_TREATMENT_OUT b where a.id = b.treatment_id  AND B.TREATMENT_METHOD IS NOT NULL AND LENGTH(B.TREATMENT_METHOD) <= 200 fetch first row only),
a.APPOINTMENT_TIME = (select b.APPOINTMENT_TIME from his_TREATMENT_OUT b where a.id = b.treatment_id fetch first row only);

update his_treatment a set
a.APPOINTMENT_DESC = (select b.DESCRIPTION from his_APPOINTMENT b where a.id = b.treatment_id fetch first row only),
a.APPOINTMENT_TIME = (select b.APPOINTMENT_TIME from his_APPOINTMENT b where a.id = b.treatment_id fetch first row only)
where exists (select 1 from his_appointment c where a.id = c.treatment_id);

DROP TABLE HIS_TREATMENT_OUT;
DROP SEQUENCE HIS_TREATMENT_OUT_SEQ;
DROP SEQUENCE HIS_TREATMENT_OUT_SEQ_3;

ALTER TABLE HIS_TREATMENT 
DROP CONSTRAINT HIS_TREATMENT_FK7;

ALTER TABLE HIS_TREATMENT 
DROP COLUMN APPOINTMENT_ID;

DROP INDEX HIS_TREATMENT_INDEX7; --CO THE INDEX K TON TAI (loi khong sao)

DROP TABLE his_APPOINTMENT;
DROP SEQUENCE his_APPOINTMENT_SEQ;
DROP SEQUENCE his_APPOINTMENT_SEQ_3;

alter trigger "HIS_RS"."HIS_TREATMENT_5" enable;