CREATE OR REPLACE VIEW HIS_RS.V_HIS_KSK_PROFILE AS
SELECT
    -- ==== 10 cot base (tu HIS_KSK_PROFILE) ====
    P.ID,
    P.CREATE_TIME,
    P.MODIFY_TIME,
    P.CREATOR,
    P.MODIFIER,
    P.APP_CREATOR,
    P.APP_MODIFIER,
    P.IS_ACTIVE,
    P.IS_DELETE,
    P.GROUP_CODE,
    -- ==== Ho so tong (HIS_KSK_PROFILE) ====
    P.PATIENT_ID,
    P.TDL_PATIENT_CODE,
    P.HOUSEHOLD_CODE,
    P.MANAGE_MEDI_ORG_CODE,
    P.PHONE_FIXED,
    P.MOTHER_TETANUS_DOSE,
    P.PREGNANCY_TETANUS_INFO,
    P.HEALTH_EXAM_RANK_ID,
    P.LAST_KSK_GENERAL_ID,
    P.LAST_EXAM_TIME,
    P.PROFILE_STATUS,
    P.LAST_UPDATE_PROFILE_TIME,
    P.NOTE,
    -- ==== Thong tin benh nhan (HIS_PATIENT) - tien to PAT_ ====
    -- Dinh danh & ho ten
    PAT.PATIENT_CODE                    AS PAT_PATIENT_CODE,
    PAT.VIR_PATIENT_NAME                AS PAT_PATIENT_NAME,
    PAT.FIRST_NAME                      AS PAT_FIRST_NAME,
    PAT.LAST_NAME                       AS PAT_LAST_NAME,
    PAT.DOB                             AS PAT_DOB,
    PAT.IS_HAS_NOT_DAY_DOB              AS PAT_IS_HAS_NOT_DAY_DOB,
    PAT.GENDER_ID                       AS PAT_GENDER_ID,
    G.GENDER_NAME                       AS PAT_GENDER_NAME,
    PAT.PERSON_CODE                     AS PAT_PERSON_CODE,
    -- Giay to tuy than / the BHYT
    PAT.CCCD_NUMBER                     AS PAT_CCCD_NUMBER,
    PAT.CMND_NUMBER                     AS PAT_CMND_NUMBER,
    PAT.PASSPORT_NUMBER                 AS PAT_PASSPORT_NUMBER,
    PAT.SOCIAL_INSURANCE_NUMBER         AS PAT_SOCIAL_INSURANCE_NUMBER,
    PAT.TDL_HEIN_CARD_NUMBER            AS PAT_HEIN_CARD_NUMBER,
    -- Nhan khau hoc
    PAT.NATIONAL_CODE                   AS PAT_NATIONAL_CODE,
    PAT.NATIONAL_NAME                   AS PAT_NATIONAL_NAME,
    PAT.ETHNIC_CODE                     AS PAT_ETHNIC_CODE,
    PAT.ETHNIC_NAME                     AS PAT_ETHNIC_NAME,
    PAT.RELIGION_NAME                   AS PAT_RELIGION_NAME,
    PAT.CAREER_CODE                     AS PAT_CAREER_CODE,
    PAT.CAREER_NAME                     AS PAT_CAREER_NAME,
    PAT.WORK_PLACE                      AS PAT_WORK_PLACE,
    -- Dia chi thuong tru
    PAT.PROVINCE_CODE                   AS PAT_PROVINCE_CODE,
    PAT.PROVINCE_NAME                   AS PAT_PROVINCE_NAME,
    PAT.DISTRICT_CODE                   AS PAT_DISTRICT_CODE,
    PAT.DISTRICT_NAME                   AS PAT_DISTRICT_NAME,
    PAT.COMMUNE_CODE                    AS PAT_COMMUNE_CODE,
    PAT.COMMUNE_NAME                    AS PAT_COMMUNE_NAME,
    PAT.ADDRESS                         AS PAT_ADDRESS,
    PAT.VIR_ADDRESS                     AS PAT_VIR_ADDRESS,
    -- Dia chi hien tai (tam tru)
    PAT.HT_PROVINCE_CODE                AS PAT_HT_PROVINCE_CODE,
    PAT.HT_PROVINCE_NAME                AS PAT_HT_PROVINCE_NAME,
    PAT.HT_DISTRICT_CODE                AS PAT_HT_DISTRICT_CODE,
    PAT.HT_DISTRICT_NAME                AS PAT_HT_DISTRICT_NAME,
    PAT.HT_COMMUNE_CODE                 AS PAT_HT_COMMUNE_CODE,
    PAT.HT_COMMUNE_NAME                 AS PAT_HT_COMMUNE_NAME,
    PAT.HT_ADDRESS                      AS PAT_HT_ADDRESS,
    PAT.VIR_HT_ADDRESS                  AS PAT_VIR_HT_ADDRESS,
    -- Lien lac
    PAT.MOBILE                          AS PAT_MOBILE,
    PAT.PHONE                           AS PAT_PHONE,
    PAT.EMAIL                           AS PAT_EMAIL,
    -- Gia dinh / ho khau
    PAT.HOUSEHOLD_CODE                  AS PAT_HOUSEHOLD_CODE,
    PAT.HOUSEHOLD_RELATION_NAME         AS PAT_HOUSEHOLD_RELATION_NAME,
    PAT.MOTHER_NAME                     AS PAT_MOTHER_NAME,
    PAT.FATHER_NAME                     AS PAT_FATHER_NAME,
    -- Lam sang co ban
    PAT.BLOOD_ABO_CODE                  AS PAT_BLOOD_ABO_CODE,
    PAT.BLOOD_RH_CODE                   AS PAT_BLOOD_RH_CODE,
    PAT.PT_PATHOLOGICAL_HISTORY         AS PAT_PATHO_HISTORY,          -- rut gon: Oracle gioi han 30 ky tu
    PAT.PT_PATHOLOGICAL_HISTORY_FAMILY  AS PAT_PATHO_HISTORY_FAMILY,   -- rut gon: Oracle gioi han 30 ky tu
    PAT.PT_ALLERGIC_HISTORY             AS PAT_ALLERGIC_HISTORY,
    PAT.IS_CHRONIC                      AS PAT_IS_CHRONIC,
    PAT.IS_TUBERCULOSIS                 AS PAT_IS_TUBERCULOSIS,
    PAT.IS_HIV                          AS PAT_IS_HIV
FROM HIS_KSK_PROFILE P
LEFT JOIN HIS_PATIENT PAT ON P.PATIENT_ID = PAT.ID
LEFT JOIN HIS_GENDER  G   ON PAT.GENDER_ID = G.ID
WHERE P.IS_ACTIVE = 1
  AND NVL(P.IS_DELETE, 0) = 0;
