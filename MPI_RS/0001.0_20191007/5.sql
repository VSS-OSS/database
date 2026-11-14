WHENEVER SQLERROR EXIT FAILURE

ALTER TABLE MPI_ACCOUNT RENAME COLUMN FULL_NAME TO VIR_FULL_NAME;
ALTER TABLE MPI_ACCOUNT RENAME COLUMN BHXH_CODE TO VIR_BHXH_CODE;

ALTER TABLE MPI_ACCOUNT 
ADD (IS_DUPLICATE NUMBER(2) );

COMMENT ON COLUMN MPI_ACCOUNT.IS_DUPLICATE IS '1-Co su trung lap the bhyt cua 2 mpi (do cap nhat the bhyt)';

ALTER TABLE MPI_ACCOUNT 
DROP CONSTRAINT MPI_ACCOUNT_UK2;

ALTER TABLE MPI_ACCOUNT ADD (VIR_UNIQUE_UUID AS (DECODE(IS_DUPLICATE,NULL,'_',ID || '_ ') || UUID));
ALTER TABLE MPI_ACCOUNT
ADD CONSTRAINT MPI_ACCOUNT_UK2 UNIQUE 
(
  VIR_UNIQUE_UUID 
)
ENABLE;

alter table MPI_ACCOUNT modify (FIRST_NAME invisible);
alter table MPI_ACCOUNT modify (LAST_NAME invisible);
alter table MPI_ACCOUNT modify (VIR_FULL_NAME invisible);
alter table MPI_ACCOUNT modify (BIRTH_DATE invisible);
alter table MPI_ACCOUNT modify (GENDER invisible);
alter table MPI_ACCOUNT modify (BHYT_NUMBER invisible);
alter table MPI_ACCOUNT modify (VIR_BHXH_CODE invisible);
alter table MPI_ACCOUNT modify (ADDRESS invisible);
alter table MPI_ACCOUNT modify (MEDI_ORG_CODE invisible);
alter table MPI_ACCOUNT modify (MEDI_ORG_NAME invisible);
alter table MPI_ACCOUNT modify (MOBILE invisible);
alter table MPI_ACCOUNT modify (FIRST_NAME visible);
alter table MPI_ACCOUNT modify (LAST_NAME visible);
alter table MPI_ACCOUNT modify (VIR_FULL_NAME visible);
alter table MPI_ACCOUNT modify (BIRTH_DATE visible);
alter table MPI_ACCOUNT modify (GENDER visible);
alter table MPI_ACCOUNT modify (BHYT_NUMBER visible);
alter table MPI_ACCOUNT modify (VIR_BHXH_CODE visible);
alter table MPI_ACCOUNT modify (ADDRESS visible);
alter table MPI_ACCOUNT modify (MEDI_ORG_CODE visible);
alter table MPI_ACCOUNT modify (MEDI_ORG_NAME visible);
alter table MPI_ACCOUNT modify (MOBILE visible);

ALTER TABLE MPI_ACCOUNT 
DROP CONSTRAINT MPI_ACCOUNT_UK2;

ALTER TABLE MPI_ACCOUNT 
DROP COLUMN VIR_UNIQUE_UUID;

COMMENT ON COLUMN MPI_ACCOUNT.IS_DUPLICATE IS '1-Co su trung lap the bhyt cua 2 mpi (do cap nhat the bhyt)';

ALTER TABLE MPI_ACCOUNT ADD (VIR_UNIQUE_BHYT AS (DECODE(IS_DUPLICATE,NULL,'_',ID || '_') || BHYT_NUMBER));

alter table MPI_ACCOUNT modify (IS_DUPLICATE invisible);
alter table MPI_ACCOUNT modify (FIRST_NAME invisible);
alter table MPI_ACCOUNT modify (LAST_NAME invisible);
alter table MPI_ACCOUNT modify (VIR_FULL_NAME invisible);
alter table MPI_ACCOUNT modify (BIRTH_DATE invisible);
alter table MPI_ACCOUNT modify (GENDER invisible);
alter table MPI_ACCOUNT modify (BHYT_NUMBER invisible);
alter table MPI_ACCOUNT modify (VIR_BHXH_CODE invisible);
alter table MPI_ACCOUNT modify (ADDRESS invisible);
alter table MPI_ACCOUNT modify (MEDI_ORG_CODE invisible);
alter table MPI_ACCOUNT modify (MEDI_ORG_NAME invisible);
alter table MPI_ACCOUNT modify (MOBILE invisible);
alter table MPI_ACCOUNT modify (VIR_UNIQUE_BHYT invisible);


alter table MPI_ACCOUNT modify (FIRST_NAME visible);
alter table MPI_ACCOUNT modify (LAST_NAME visible);
alter table MPI_ACCOUNT modify (VIR_FULL_NAME visible);
alter table MPI_ACCOUNT modify (BIRTH_DATE visible);
alter table MPI_ACCOUNT modify (GENDER visible);
alter table MPI_ACCOUNT modify (BHYT_NUMBER visible);
alter table MPI_ACCOUNT modify (VIR_BHXH_CODE visible);
alter table MPI_ACCOUNT modify (IS_DUPLICATE visible);
alter table MPI_ACCOUNT modify (VIR_UNIQUE_BHYT visible);
alter table MPI_ACCOUNT modify (ADDRESS visible);
alter table MPI_ACCOUNT modify (MEDI_ORG_CODE visible);
alter table MPI_ACCOUNT modify (MEDI_ORG_NAME visible);
alter table MPI_ACCOUNT modify (MOBILE visible);

