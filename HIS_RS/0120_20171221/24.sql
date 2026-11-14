ALTER TABLE HIS_DB_LOG DROP COLUMN ERRM;

ALTER TABLE HIS_DB_LOG ADD (ERRM VARCHAR2(4000) );

alter table HIS_DEPARTMENT modify (G_CODE invisible);
alter table HIS_DEPARTMENT modify (BHYT_CODE invisible);
alter table HIS_DEPARTMENT modify (BRANCH_ID invisible);
alter table HIS_DEPARTMENT modify (IS_AUTO_RECEIVE_PATIENT invisible);
alter table HIS_DEPARTMENT modify (NUM_ORDER invisible);
alter table HIS_DEPARTMENT modify (IS_CLINICAL invisible);
alter table HIS_DEPARTMENT modify (THEORY_PATIENT_COUNT invisible);
alter table HIS_DEPARTMENT modify (REALITY_PATIENT_COUNT invisible);

alter table HIS_DEPARTMENT modify (BRANCH_ID visible);
alter table HIS_DEPARTMENT modify (BHYT_CODE visible);
alter table HIS_DEPARTMENT modify (NUM_ORDER visible);
alter table HIS_DEPARTMENT modify (IS_AUTO_RECEIVE_PATIENT visible);
alter table HIS_DEPARTMENT modify (IS_CLINICAL visible);
alter table HIS_DEPARTMENT modify (THEORY_PATIENT_COUNT visible);
alter table HIS_DEPARTMENT modify (REALITY_PATIENT_COUNT visible);
alter table HIS_DEPARTMENT modify (G_CODE visible);

