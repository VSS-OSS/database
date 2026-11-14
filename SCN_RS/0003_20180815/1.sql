ALTER TABLE SCN_DEATH 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_DEATH 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_DEATH ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_DEATH 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_DEATH 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_ACCIDENT_HURT ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_ALLERGIC 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_ALLERGIC 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_ALLERGIC ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_ALLERGIC 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_ALLERGIC 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_BORN 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_BORN 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_BORN ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_BORN 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_BORN 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_DISABILITY 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_DISABILITY 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_DISABILITY ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_DISABILITY 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_DISABILITY 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_DISEASE 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_DISEASE 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_DISEASE ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_DISEASE 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_DISEASE 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_HEALTH_RISK 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_HEALTH_RISK 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_HEALTH_RISK ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_HEALTH_RISK 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_HEALTH_RISK 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_NUTRITION 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_NUTRITION 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_NUTRITION ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_NUTRITION 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_NUTRITION 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_REPRODUCTION 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_REPRODUCTION 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_REPRODUCTION ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_REPRODUCTION 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_REPRODUCTION 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

ALTER TABLE SCN_SURGERY 
ADD (FIRST_NAME VARCHAR2(30) );

ALTER TABLE SCN_SURGERY 
ADD (LAST_NAME VARCHAR2(70) );

ALTER TABLE SCN_SURGERY ADD (VIR_PERSON_NAME AS (DECODE(LAST_NAME,NULL,'',LAST_NAME || ' ') || FIRST_NAME));

ALTER TABLE SCN_SURGERY 
ADD (DOB NUMBER(14) );

ALTER TABLE SCN_SURGERY 
ADD (IS_HAS_NOT_DAY_DOB NUMBER(2) );

alter table SCN_ALLERGIC modify (ALLERGIC_TYPE_ID invisible);
alter table SCN_ALLERGIC modify (DESCRIPTION invisible);
alter table SCN_ALLERGIC modify (ALLERGIC_TYPE_ID visible);
alter table SCN_ALLERGIC modify (DESCRIPTION visible);
alter table SCN_BORN modify (WEIGHT invisible);
alter table SCN_BORN modify (HEIGHT invisible);
alter table SCN_BORN modify (MALFORMATION invisible);
alter table SCN_BORN modify (IS_SURGERY invisible);
alter table SCN_BORN modify (IS_PREMATURELY invisible);
alter table SCN_BORN modify (IS_SUFFOCATE invisible);
alter table SCN_BORN modify (DESCRIPTION invisible);
alter table SCN_BORN modify (BLOOD_ABO_CODE invisible);
alter table SCN_BORN modify (BLOOD_RH_CODE invisible);
alter table SCN_BORN modify (WEIGHT visible);
alter table SCN_BORN modify (HEIGHT visible);
alter table SCN_BORN modify (MALFORMATION visible);
alter table SCN_BORN modify (IS_SURGERY visible);
alter table SCN_BORN modify (IS_PREMATURELY visible);
alter table SCN_BORN modify (IS_SUFFOCATE visible);
alter table SCN_BORN modify (DESCRIPTION visible);
alter table SCN_BORN modify (BLOOD_ABO_CODE visible);
alter table SCN_BORN modify (BLOOD_RH_CODE visible);
alter table SCN_DEATH modify (DEATH_TIME invisible);
alter table SCN_DEATH modify (DEATH_LOCATION_TYPE_ID invisible);
alter table SCN_DEATH modify (IS_CBYT_CARE invisible);
alter table SCN_DEATH modify (DEATH_CAUSE invisible);
alter table SCN_DEATH modify (COLLECTOR invisible);
alter table SCN_DEATH modify (DESCRIPTION invisible);
alter table SCN_DEATH modify (DEATH_TIME visible);
alter table SCN_DEATH modify (DEATH_LOCATION_TYPE_ID visible);
alter table SCN_DEATH modify (IS_CBYT_CARE visible);
alter table SCN_DEATH modify (DEATH_CAUSE visible);
alter table SCN_DEATH modify (COLLECTOR visible);
alter table SCN_DEATH modify (DESCRIPTION visible);
alter table SCN_DISABILITY modify (DISABILITY_TYPE_ID invisible);
alter table SCN_DISABILITY modify (DESCRIPTION invisible);
alter table SCN_DISABILITY modify (DISABILITY_TYPE_ID visible);
alter table SCN_DISABILITY modify (DESCRIPTION visible);
alter table SCN_DISEASE modify (DISEASE_TYPE_ID invisible);
alter table SCN_DISEASE modify (DESCRIPTION invisible);
alter table SCN_DISEASE modify (DISEASE_TYPE_ID visible);
alter table SCN_DISEASE modify (DESCRIPTION visible);
alter table SCN_HEALTH_RISK modify (HEALTH_RISK_TYPE_ID invisible);
alter table SCN_HEALTH_RISK modify (IS_REGULARLY invisible);
alter table SCN_HEALTH_RISK modify (IS_QUIT invisible);
alter table SCN_HEALTH_RISK modify (DESCRIPTION invisible);
alter table SCN_HEALTH_RISK modify (HEALTH_RISK_TYPE_ID visible);
alter table SCN_HEALTH_RISK modify (IS_REGULARLY visible);
alter table SCN_HEALTH_RISK modify (IS_QUIT visible);
alter table SCN_HEALTH_RISK modify (DESCRIPTION visible);
alter table SCN_NUTRITION modify (MEASURE_TIME invisible);
alter table SCN_NUTRITION modify (WEIGHT invisible);
alter table SCN_NUTRITION modify (HEIGHT invisible);
alter table SCN_NUTRITION modify (IS_WEIGHT_SDD invisible);
alter table SCN_NUTRITION modify (IS_HEIGHT_SDD invisible);
alter table SCN_NUTRITION modify (MEASURE_TIME visible);
alter table SCN_NUTRITION modify (WEIGHT visible);
alter table SCN_NUTRITION modify (HEIGHT visible);
alter table SCN_NUTRITION modify (IS_WEIGHT_SDD visible);
alter table SCN_NUTRITION modify (IS_HEIGHT_SDD visible);
alter table SCN_REPRODUCTION modify (CONTRACEPTION invisible);
alter table SCN_REPRODUCTION modify (PREGNANCY_LAST invisible);
alter table SCN_REPRODUCTION modify (PREGNANCY_COUNT invisible);
alter table SCN_REPRODUCTION modify (MISCARRIAGE_COUNT invisible);
alter table SCN_REPRODUCTION modify (ABORTION_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_SURGERY_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_HARD_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_PREMATURELY_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_LIVING_COUNT invisible);
alter table SCN_REPRODUCTION modify (GYNECOLOGY_DISEASE invisible);
alter table SCN_REPRODUCTION modify (CONTRACEPTION visible);
alter table SCN_REPRODUCTION modify (PREGNANCY_LAST visible);
alter table SCN_REPRODUCTION modify (PREGNANCY_COUNT visible);
alter table SCN_REPRODUCTION modify (MISCARRIAGE_COUNT visible);
alter table SCN_REPRODUCTION modify (ABORTION_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_SURGERY_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_HARD_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_PREMATURELY_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_LIVING_COUNT visible);
alter table SCN_REPRODUCTION modify (GYNECOLOGY_DISEASE visible);
alter table SCN_SURGERY modify (SURGERY_TIME invisible);
alter table SCN_SURGERY modify (SURGERY_PART invisible);
alter table SCN_SURGERY modify (DESCRIPTION invisible);
alter table SCN_SURGERY modify (SURGERY_TIME visible);
alter table SCN_SURGERY modify (SURGERY_PART visible);
alter table SCN_SURGERY modify (DESCRIPTION visible);

alter table SCN_ACCIDENT_HURT modify (ACCIDENT_TIME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_LOCATION_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_BODY_PART_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HURT_TYPE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_RESULT_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_CARE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_POISON_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_VEHICLE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HELMET_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (CONTENT invisible);
alter table SCN_ACCIDENT_HURT modify (IS_USE_ALCOHOL invisible);
alter table SCN_ACCIDENT_HURT modify (PROVINCE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (DISTRICT_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (COMMUNE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ADDRESS invisible);
alter table SCN_ACCIDENT_HURT modify (VIR_ADDRESS invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_TIME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_LOCATION_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_BODY_PART_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HURT_TYPE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_RESULT_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_CARE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_POISON_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_VEHICLE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HELMET_NAME visible);
alter table SCN_ACCIDENT_HURT modify (CONTENT visible);
alter table SCN_ACCIDENT_HURT modify (IS_USE_ALCOHOL visible);
alter table SCN_ACCIDENT_HURT modify (PROVINCE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (DISTRICT_NAME visible);
alter table SCN_ACCIDENT_HURT modify (COMMUNE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ADDRESS visible);
alter table SCN_ACCIDENT_HURT modify (VIR_ADDRESS visible);

ALTER TABLE SCN_DEATH 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_DEATH 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_DEATH 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_DEATH 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_ACCIDENT_HURT 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_ALLERGIC 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_ALLERGIC 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_ALLERGIC 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_ALLERGIC 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_BORN 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_BORN 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_BORN 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_BORN 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_DISABILITY 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_DISABILITY 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_DISABILITY 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_DISABILITY 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_DISEASE 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_DISEASE 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_DISEASE 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_DISEASE 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_HEALTH_RISK 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_HEALTH_RISK 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_HEALTH_RISK 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_HEALTH_RISK 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_NUTRITION 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_NUTRITION 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_NUTRITION 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_NUTRITION 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_REPRODUCTION 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_REPRODUCTION 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_REPRODUCTION 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_REPRODUCTION 
ADD (ETHNIC_NAME VARCHAR2(100) );

ALTER TABLE SCN_SURGERY 
ADD (GENDER_NAME VARCHAR2(100) );

ALTER TABLE SCN_SURGERY 
ADD (PERSON_ADDRESS VARCHAR2(1000) );

ALTER TABLE SCN_SURGERY 
ADD (CAREER_NAME VARCHAR2(100) );

ALTER TABLE SCN_SURGERY 
ADD (ETHNIC_NAME VARCHAR2(100) );

alter table SCN_ACCIDENT_HURT modify (ACCIDENT_TIME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_LOCATION_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_BODY_PART_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HURT_TYPE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_RESULT_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_CARE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_POISON_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_VEHICLE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HELMET_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (CONTENT invisible);
alter table SCN_ACCIDENT_HURT modify (IS_USE_ALCOHOL invisible);
alter table SCN_ACCIDENT_HURT modify (PROVINCE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (DISTRICT_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (COMMUNE_NAME invisible);
alter table SCN_ACCIDENT_HURT modify (ADDRESS invisible);
alter table SCN_ACCIDENT_HURT modify (VIR_ADDRESS invisible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_TIME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_LOCATION_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_BODY_PART_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HURT_TYPE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_RESULT_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_CARE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_POISON_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_VEHICLE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ACCIDENT_HELMET_NAME visible);
alter table SCN_ACCIDENT_HURT modify (CONTENT visible);
alter table SCN_ACCIDENT_HURT modify (IS_USE_ALCOHOL visible);
alter table SCN_ACCIDENT_HURT modify (PROVINCE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (DISTRICT_NAME visible);
alter table SCN_ACCIDENT_HURT modify (COMMUNE_NAME visible);
alter table SCN_ACCIDENT_HURT modify (ADDRESS visible);
alter table SCN_ACCIDENT_HURT modify (VIR_ADDRESS visible);
alter table SCN_ALLERGIC modify (ALLERGIC_TYPE_ID invisible);
alter table SCN_ALLERGIC modify (DESCRIPTION invisible);
alter table SCN_ALLERGIC modify (ALLERGIC_TYPE_ID visible);
alter table SCN_ALLERGIC modify (DESCRIPTION visible);
alter table SCN_BORN modify (WEIGHT invisible);
alter table SCN_BORN modify (HEIGHT invisible);
alter table SCN_BORN modify (MALFORMATION invisible);
alter table SCN_BORN modify (IS_SURGERY invisible);
alter table SCN_BORN modify (IS_PREMATURELY invisible);
alter table SCN_BORN modify (IS_SUFFOCATE invisible);
alter table SCN_BORN modify (DESCRIPTION invisible);
alter table SCN_BORN modify (BLOOD_ABO_CODE invisible);
alter table SCN_BORN modify (BLOOD_RH_CODE invisible);
alter table SCN_BORN modify (WEIGHT visible);
alter table SCN_BORN modify (HEIGHT visible);
alter table SCN_BORN modify (MALFORMATION visible);
alter table SCN_BORN modify (IS_SURGERY visible);
alter table SCN_BORN modify (IS_PREMATURELY visible);
alter table SCN_BORN modify (IS_SUFFOCATE visible);
alter table SCN_BORN modify (DESCRIPTION visible);
alter table SCN_BORN modify (BLOOD_ABO_CODE visible);
alter table SCN_BORN modify (BLOOD_RH_CODE visible);
alter table SCN_DEATH modify (DEATH_TIME invisible);
alter table SCN_DEATH modify (DEATH_LOCATION_TYPE_ID invisible);
alter table SCN_DEATH modify (IS_CBYT_CARE invisible);
alter table SCN_DEATH modify (DEATH_CAUSE invisible);
alter table SCN_DEATH modify (COLLECTOR invisible);
alter table SCN_DEATH modify (DESCRIPTION invisible);
alter table SCN_DEATH modify (DEATH_TIME visible);
alter table SCN_DEATH modify (DEATH_LOCATION_TYPE_ID visible);
alter table SCN_DEATH modify (IS_CBYT_CARE visible);
alter table SCN_DEATH modify (DEATH_CAUSE visible);
alter table SCN_DEATH modify (COLLECTOR visible);
alter table SCN_DEATH modify (DESCRIPTION visible);
alter table SCN_DISABILITY modify (DISABILITY_TYPE_ID invisible);
alter table SCN_DISABILITY modify (DESCRIPTION invisible);
alter table SCN_DISABILITY modify (DISABILITY_TYPE_ID visible);
alter table SCN_DISABILITY modify (DESCRIPTION visible);
alter table SCN_DISEASE modify (DISEASE_TYPE_ID invisible);
alter table SCN_DISEASE modify (DESCRIPTION invisible);
alter table SCN_DISEASE modify (DISEASE_TYPE_ID visible);
alter table SCN_DISEASE modify (DESCRIPTION visible);
alter table SCN_HEALTH_RISK modify (HEALTH_RISK_TYPE_ID invisible);
alter table SCN_HEALTH_RISK modify (IS_REGULARLY invisible);
alter table SCN_HEALTH_RISK modify (IS_QUIT invisible);
alter table SCN_HEALTH_RISK modify (DESCRIPTION invisible);
alter table SCN_HEALTH_RISK modify (HEALTH_RISK_TYPE_ID visible);
alter table SCN_HEALTH_RISK modify (IS_REGULARLY visible);
alter table SCN_HEALTH_RISK modify (IS_QUIT visible);
alter table SCN_HEALTH_RISK modify (DESCRIPTION visible);
alter table SCN_NUTRITION modify (MEASURE_TIME invisible);
alter table SCN_NUTRITION modify (WEIGHT invisible);
alter table SCN_NUTRITION modify (HEIGHT invisible);
alter table SCN_NUTRITION modify (IS_WEIGHT_SDD invisible);
alter table SCN_NUTRITION modify (IS_HEIGHT_SDD invisible);
alter table SCN_NUTRITION modify (MEASURE_TIME visible);
alter table SCN_NUTRITION modify (WEIGHT visible);
alter table SCN_NUTRITION modify (HEIGHT visible);
alter table SCN_NUTRITION modify (IS_WEIGHT_SDD visible);
alter table SCN_NUTRITION modify (IS_HEIGHT_SDD visible);
alter table SCN_REPRODUCTION modify (CONTRACEPTION invisible);
alter table SCN_REPRODUCTION modify (PREGNANCY_LAST invisible);
alter table SCN_REPRODUCTION modify (PREGNANCY_COUNT invisible);
alter table SCN_REPRODUCTION modify (MISCARRIAGE_COUNT invisible);
alter table SCN_REPRODUCTION modify (ABORTION_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_SURGERY_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_HARD_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_PREMATURELY_COUNT invisible);
alter table SCN_REPRODUCTION modify (BORN_LIVING_COUNT invisible);
alter table SCN_REPRODUCTION modify (GYNECOLOGY_DISEASE invisible);
alter table SCN_REPRODUCTION modify (CONTRACEPTION visible);
alter table SCN_REPRODUCTION modify (PREGNANCY_LAST visible);
alter table SCN_REPRODUCTION modify (PREGNANCY_COUNT visible);
alter table SCN_REPRODUCTION modify (MISCARRIAGE_COUNT visible);
alter table SCN_REPRODUCTION modify (ABORTION_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_SURGERY_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_HARD_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_PREMATURELY_COUNT visible);
alter table SCN_REPRODUCTION modify (BORN_LIVING_COUNT visible);
alter table SCN_REPRODUCTION modify (GYNECOLOGY_DISEASE visible);
alter table SCN_SURGERY modify (SURGERY_TIME invisible);
alter table SCN_SURGERY modify (SURGERY_PART invisible);
alter table SCN_SURGERY modify (DESCRIPTION invisible);
alter table SCN_SURGERY modify (SURGERY_TIME visible);
alter table SCN_SURGERY modify (SURGERY_PART visible);
alter table SCN_SURGERY modify (DESCRIPTION visible);

