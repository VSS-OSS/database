DROP INDEX HIS_TREATMENT_INDEX18;

alter index HIS_TREATMENT_INDEX19 rebuild online parallel 20 nologging;
alter index HIS_TREATMENT_INDEX19 noparallel;
alter index HIS_TREATMENT_INDEX19 logging;