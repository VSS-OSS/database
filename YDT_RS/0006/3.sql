ALTER TABLE YDT_TREATMENT  
MODIFY (BRANCH_CODE NOT NULL);

ALTER TABLE YDT_TREATMENT  
MODIFY (BRANCH_NAME NOT NULL);

update ydt_treatment set treatment_code = '.' where treatment_code is null;

ALTER TABLE YDT_TREATMENT  
MODIFY (TREATMENT_CODE NOT NULL);

COMMENT ON COLUMN YDT_TREATMENT.TREATMENT_CODE IS '';

ALTER TABLE YDT_VITAMIN_A 
ADD (IS_MALNUTRITION NUMBER(2) );

COMMENT ON COLUMN YDT_VITAMIN_A.IS_MALNUTRITION IS '1-Tre em bi coi xuong suy dinh duong';

alter table YDT_VITAMIN_A modify (IS_ONE_MONTH_BORN invisible);
alter table YDT_VITAMIN_A modify (AMOUNT invisible);
alter table YDT_VITAMIN_A modify (EXECUTE_TIME invisible);
alter table YDT_VITAMIN_A modify (EXECUTE_LOGINNAME invisible);
alter table YDT_VITAMIN_A modify (EXECUTE_USERNAME invisible);
alter table YDT_VITAMIN_A modify (EXECUTE_ROOM_NAME invisible);
alter table YDT_VITAMIN_A modify (EXECUTE_DEPARTMENT_NAME invisible);
alter table YDT_VITAMIN_A modify (VIR_PERSON_NAME invisible);
alter table YDT_VITAMIN_A modify (IS_ONE_MONTH_BORN visible);
alter table YDT_VITAMIN_A modify (AMOUNT visible);
alter table YDT_VITAMIN_A modify (EXECUTE_TIME visible);
alter table YDT_VITAMIN_A modify (EXECUTE_LOGINNAME visible);
alter table YDT_VITAMIN_A modify (EXECUTE_USERNAME visible);
alter table YDT_VITAMIN_A modify (EXECUTE_ROOM_NAME visible);
alter table YDT_VITAMIN_A modify (EXECUTE_DEPARTMENT_NAME visible);
alter table YDT_VITAMIN_A modify (VIR_PERSON_NAME visible);

