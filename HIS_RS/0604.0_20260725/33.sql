alter table "HIS_RS"."HIS_HEALTH_VACCINATION" add constraint HIS_HEALTH_VACCINATION_FK1 foreign key("TREATMENT_ID") references "HIS_TREATMENT"("ID");
alter table "HIS_RS"."HIS_HEALTH_VACCINATION" add constraint HIS_HEALTH_VACCINATION_FK2 foreign key("SERVICE_REQ_ID") references "HIS_SERVICE_REQ"("ID");
alter table "HIS_RS"."HIS_HEALTH_VACCINATION" add constraint HIS_HEALTH_VACCINATION_FK3 foreign key("PATIENT_ID") references "HIS_PATIENT"("ID");

COMMIT;