ALTER TABLE CER_CA 
ADD (PROVINCE_NAME VARCHAR2(100) );

COMMENT ON COLUMN CER_CA.PROVINCE_NAME IS 'Bat buoc de tao duoc chung thu (bkav y/c)';

alter table CER_CA modify (ADDRESS invisible);
alter table CER_CA modify (PCA_NAME invisible);
alter table CER_CA modify (PCA_SERIAL invisible);
alter table CER_CA modify (PCA_EXPIRE_DATE_FROM invisible);
alter table CER_CA modify (PCA_EXPIRE_DATE_TO invisible);
alter table CER_CA modify (IS_SYNC_PCA invisible);
alter table CER_CA modify (IS_SYNC_PCA_FAIL invisible);
alter table CER_CA modify (SYNC_PCA_FAIL_COUNT invisible);
alter table CER_CA modify (ADDRESS visible);
alter table CER_CA modify (PCA_NAME visible);
alter table CER_CA modify (PCA_SERIAL visible);
alter table CER_CA modify (PCA_EXPIRE_DATE_FROM visible);
alter table CER_CA modify (PCA_EXPIRE_DATE_TO visible);
alter table CER_CA modify (IS_SYNC_PCA visible);
alter table CER_CA modify (IS_SYNC_PCA_FAIL visible);
alter table CER_CA modify (SYNC_PCA_FAIL_COUNT visible);

