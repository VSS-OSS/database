--LUU Y: FILE SCRIPT DA CHAY (NHAM) TREN DB RELEASE

ALTER TABLE HIS_ICD 
ADD (ICD_CHAPTER_CODE VARCHAR2(7) );

ALTER TABLE HIS_ICD 
ADD (ICD_CHAPTER_NAME VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (ICD_GROUP_CODE VARCHAR2(7) );

ALTER TABLE HIS_ICD 
ADD (ICD_GROUP_NAME VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (ICD_TYPE_CODE VARCHAR2(3) );

ALTER TABLE HIS_ICD 
ADD (ICD_TYPE_NAME VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (BYT_REPORT_CODE VARCHAR2(3) );

ALTER TABLE HIS_ICD 
ADD (ICD_CHAPTER_NAME_EN VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (ICD_GROUP_NAME_EN VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (ICD_TYPE_NAME_EN VARCHAR2(500) );

alter table HIS_ICD modify (ICD_NAME_COMMON invisible);
alter table HIS_ICD modify (ICD_CHAPTER_ID invisible);
alter table HIS_ICD modify (ICD_GROUP_ID invisible);
alter table HIS_ICD modify (IS_HEIN_NDS invisible);
alter table HIS_ICD modify (ICD_CHAPTER_CODE invisible);
alter table HIS_ICD modify (ICD_CHAPTER_NAME invisible);
alter table HIS_ICD modify (ICD_GROUP_CODE invisible);
alter table HIS_ICD modify (ICD_GROUP_NAME invisible);
alter table HIS_ICD modify (ICD_TYPE_CODE invisible);
alter table HIS_ICD modify (ICD_TYPE_NAME invisible);
alter table HIS_ICD modify (BYT_REPORT_CODE invisible);
alter table HIS_ICD modify (ICD_CHAPTER_NAME_EN invisible);
alter table HIS_ICD modify (ICD_GROUP_NAME_EN invisible);
alter table HIS_ICD modify (ICD_TYPE_NAME_EN invisible);

alter table HIS_ICD modify (ICD_CHAPTER_CODE visible);
alter table HIS_ICD modify (ICD_CHAPTER_NAME visible);
alter table HIS_ICD modify (ICD_CHAPTER_NAME_EN visible);
alter table HIS_ICD modify (ICD_GROUP_CODE visible);
alter table HIS_ICD modify (ICD_GROUP_NAME visible);
alter table HIS_ICD modify (ICD_GROUP_NAME_EN visible);
alter table HIS_ICD modify (ICD_TYPE_CODE visible);
alter table HIS_ICD modify (ICD_TYPE_NAME visible);
alter table HIS_ICD modify (ICD_TYPE_NAME_EN visible);
alter table HIS_ICD modify (BYT_REPORT_CODE visible);
alter table HIS_ICD modify (ICD_NAME_COMMON visible);
alter table HIS_ICD modify (ICD_CHAPTER_ID visible);
alter table HIS_ICD modify (ICD_GROUP_ID visible);
alter table HIS_ICD modify (IS_HEIN_NDS visible);
ALTER TABLE HIS_ICD 
ADD (SUB_CODE_1 VARCHAR2(7) );

ALTER TABLE HIS_ICD 
ADD (SUB_NAME_1 VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (SUB_NAME_1_EN VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (SUB_CODE_2 VARCHAR2(7) );

ALTER TABLE HIS_ICD 
ADD (COLUMN2 VARCHAR2(500) );

ALTER TABLE HIS_ICD 
ADD (SUB_NAME_2_EN VARCHAR2(500) );

ALTER TABLE HIS_ICD RENAME COLUMN ICD_CHAPTER_CODE TO CHAPTER_CODE;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_CHAPTER_NAME TO CHAPTER_NAME;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_CHAPTER_NAME_EN TO CHAPTER_NAME_EN;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_GROUP_CODE TO SUB_CODE;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_GROUP_NAME TO SUB_NAME;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_GROUP_NAME_EN TO SUB_NAME_EN;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_TYPE_CODE TO TYPE_CODE;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_TYPE_NAME TO TYPE_NAME;

ALTER TABLE HIS_ICD RENAME COLUMN ICD_TYPE_NAME_EN TO TYPE_NAME_EN;

alter table HIS_ICD modify (TYPE_CODE invisible);
alter table HIS_ICD modify (TYPE_NAME invisible);
alter table HIS_ICD modify (TYPE_NAME_EN invisible);
alter table HIS_ICD modify (BYT_REPORT_CODE invisible);
alter table HIS_ICD modify (ICD_NAME_COMMON invisible);
alter table HIS_ICD modify (ICD_CHAPTER_ID invisible);
alter table HIS_ICD modify (ICD_GROUP_ID invisible);
alter table HIS_ICD modify (IS_HEIN_NDS invisible);
alter table HIS_ICD modify (TYPE_CODE visible);
alter table HIS_ICD modify (TYPE_NAME visible);
alter table HIS_ICD modify (TYPE_NAME_EN visible);
alter table HIS_ICD modify (BYT_REPORT_CODE visible);
alter table HIS_ICD modify (ICD_NAME_COMMON visible);
alter table HIS_ICD modify (ICD_CHAPTER_ID visible);
alter table HIS_ICD modify (ICD_GROUP_ID visible);
alter table HIS_ICD modify (IS_HEIN_NDS visible);

ALTER TABLE HIS_ICD RENAME COLUMN COLUMN2 TO SUB_NAME_2;