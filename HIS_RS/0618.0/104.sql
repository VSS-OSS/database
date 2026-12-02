-- TK-272: BVNTP - Ten benh nhan loi font (go VNI/dau to hop, ky tu an, khoang trang dac biet) lam ky so bao "Luu file that bai".
-- Chuan hoa ho ten da luu, giong ham NormalizeName (frontend HIS.UC.UCPatientRaw.Base.PatientNameUtil, backend MOS HisPatientUtil):
--   ghep dau to hop (COMPOSE), bo ky tu an (U+200B, U+200C, U+200D, U+2060, U+FEFF, U+00AD), doi khoang trang dac biet/tab/xuong dong
--   thanh dau cach, bo ky tu dieu khien, gop dau cach, TRIM. Khong doi chu hoa/thuong.
--   KHONG xoa dau rong con sot sau COMPOSE (xoa dau co the doi ten nguoi ta): ten do giu nguyen, nguoi dung sua tay khi gap canh bao.
-- Chi cap nhat dong co ten khac ban chuan hoa; chay lai nhieu lan khong doi gi them.
-- Pham vi: HIS_PATIENT (LAST_NAME, FIRST_NAME) va ban sao tren HIS_TREATMENT (TDL_PATIENT_LAST_NAME, TDL_PATIENT_FIRST_NAME,
--   TDL_PATIENT_NAME, TDL_PATIENT_UNSIGNED_NAME). Cac cot TDL_PATIENT_*NAME o bang chi tiet khac (chi hien thi) khong sua o day.
-- Phan EMR (ho so, thu muc luu tep, duong dan van ban): EMR_RS/0117.0/2.sql.

-- (1) HIS_PATIENT
MERGE INTO HIS_PATIENT P
USING (
  SELECT ID, LN, FN FROM (
    SELECT ID, LAST_NAME, FIRST_NAME,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TO_CHAR(COMPOSE(LAST_NAME)), TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), ' {2,}', ' ')) LN,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TO_CHAR(COMPOSE(FIRST_NAME)), TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), ' {2,}', ' ')) FN
      FROM HIS_PATIENT)
   WHERE NVL(LN, '~') <> NVL(LAST_NAME, '~') OR NVL(FN, '~') <> NVL(FIRST_NAME, '~')
) S
ON (P.ID = S.ID)
WHEN MATCHED THEN UPDATE SET P.LAST_NAME = S.LN, P.FIRST_NAME = S.FN;
COMMIT;

-- (2) HIS_TREATMENT (ban sao ho ten). TDL_PATIENT_NAME, TDL_PATIENT_UNSIGNED_NAME von luu kem mot dau cach cuoi: so sanh sau RTRIM
--     va giu lai dau cach cuoi khi sua, chi sua ho so co ten loi that.
MERGE INTO HIS_TREATMENT T
USING (
  SELECT ID, LN, FN,
         PN || CASE WHEN TDL_PATIENT_NAME LIKE '% ' THEN ' ' END PN,
         UN || CASE WHEN TDL_PATIENT_UNSIGNED_NAME LIKE '% ' THEN ' ' END UN
    FROM (
    SELECT ID, TDL_PATIENT_LAST_NAME, TDL_PATIENT_FIRST_NAME, TDL_PATIENT_NAME, TDL_PATIENT_UNSIGNED_NAME,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TO_CHAR(COMPOSE(TDL_PATIENT_LAST_NAME)), TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), ' {2,}', ' ')) LN,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TO_CHAR(COMPOSE(TDL_PATIENT_FIRST_NAME)), TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), ' {2,}', ' ')) FN,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TO_CHAR(COMPOSE(TDL_PATIENT_NAME)), TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), ' {2,}', ' ')) PN,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TDL_PATIENT_UNSIGNED_NAME, TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), TO_CHAR(UNISTR('[\0300-\036F]')), ''), ' {2,}', ' ')) UN
      FROM HIS_TREATMENT)
   WHERE NVL(LN, '~') <> NVL(TDL_PATIENT_LAST_NAME, '~') OR NVL(FN, '~') <> NVL(TDL_PATIENT_FIRST_NAME, '~')
      OR NVL(PN, '~') <> NVL(RTRIM(TDL_PATIENT_NAME), '~') OR NVL(UN, '~') <> NVL(RTRIM(TDL_PATIENT_UNSIGNED_NAME), '~')
) S
ON (T.ID = S.ID)
WHEN MATCHED THEN UPDATE SET T.TDL_PATIENT_LAST_NAME = S.LN, T.TDL_PATIENT_FIRST_NAME = S.FN,
                             T.TDL_PATIENT_NAME = S.PN, T.TDL_PATIENT_UNSIGNED_NAME = S.UN;
COMMIT;
