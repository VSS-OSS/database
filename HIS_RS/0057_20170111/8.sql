select count(1) from his_service_mety where service_unit_id is null;
select count(1) from his_service_maty where service_unit_id is null;

ALTER TABLE HIS_SERVICE_MATY  
MODIFY (SERVICE_UNIT_ID NOT NULL);

ALTER TABLE HIS_SERVICE_METY  
MODIFY (SERVICE_UNIT_ID NOT NULL);
