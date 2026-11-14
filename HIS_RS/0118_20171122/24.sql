--chay tay: drop bang death

update his_treatment a set 
a.DEATH_TIME = (select b.DEATH_TIME from his_DEATH b where b.treatment_id = a.id fetch first row only),
a.DEATH_CAUSE_ID = (select b.DEATH_CAUSE_ID from his_DEATH b where b.treatment_id = a.id fetch first row only),
a.DEATH_WITHIN_ID = (select b.DEATH_WITHIN_ID from his_DEATH b where b.treatment_id = a.id fetch first row only),
a.HAS_AUPOPSY = (select b.HAS_AUPOPSY from his_DEATH b where b.treatment_id = a.id fetch first row only),
a.MAIN_CAUSE = (select b.MAIN_CAUSE from his_DEATH b where b.treatment_id = a.id fetch first row only),
a.SURGERY = (select b.SURGERY from his_DEATH b where b.treatment_id = a.id fetch first row only);

ALTER TABLE "HIS_RS"."HIS_TREATMENT" ADD CONSTRAINT "HIS_TREATMENT_CHK13" CHECK (LENGTH(DEATH_TIME) = 14) ENABLE;

drop table HIS_DEATH;
drop sequence HIS_DEATH_SEQ;
drop view "HIS_RS"."V_HIS_DEATH";

