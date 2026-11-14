ALTER TABLE SAR_REPORT 
DROP COLUMN JSON_READER;

ALTER TABLE SAR_REPORT 
ADD (JSON_READER VARCHAR2(4000) );

alter table SAR_REPORT modify (VIR_TOTAL_TIME invisible);
alter table SAR_REPORT modify (VIR_QUERY_TIME invisible);
alter table SAR_REPORT modify (VIR_PREPARE_DATA_TIME invisible);
alter table SAR_REPORT modify (VIR_GENERATE_FILE_TIME invisible);
alter table SAR_REPORT modify (VIR_TOTAL_TIME visible);
alter table SAR_REPORT modify (VIR_QUERY_TIME visible);
alter table SAR_REPORT modify (VIR_PREPARE_DATA_TIME visible);
alter table SAR_REPORT modify (VIR_GENERATE_FILE_TIME visible);