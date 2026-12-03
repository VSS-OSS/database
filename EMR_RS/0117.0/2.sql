-- TK-272: BVNTP - Ten benh nhan loi font (go VNI/dau to hop, ky tu an, khoang trang dac biet) lam ky so bao "Luu file that bai".
-- Sua ho so EMR da luu (di cung HIS_RS/0618.0/104.sql). Chuan hoa giong ham NormalizeName cua HIS/MOS. Chay lai khong doi gi them.
-- (1) Ho ten va ten khong dau tren EMR_TREATMENT.
-- (2) STORAGE_FOLDER_NAME con dau rong/ky tu an hoac co '#': de trong, EMR tu dung lai theo mau cau hinh
--     (DocumentSaveFolderGenerator.GetFolderName) tu ten da sua o lan ky sau. Van ban da luu giu nguyen duong dan cu.
-- (3) Duong dan van ban, phien ban co '#': doi thanh '%23'.

-- (1) EMR_TREATMENT: ho ten, ten khong dau
MERGE INTO EMR_TREATMENT T
USING (
  SELECT ID, LN, FN,
         UPPER(REPLACE(REPLACE(REGEXP_REPLACE(TO_CHAR(DECOMPOSE(TRIM(LN || ' ' || FN))), TO_CHAR(UNISTR('[\0300-\036F]')), ''),
               TO_CHAR(UNISTR('\0110')), 'D'), TO_CHAR(UNISTR('\0111')), 'd')) UN
    FROM (
    SELECT ID, LAST_NAME, FIRST_NAME, PATIENT_NAME_UNSIGN,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TO_CHAR(COMPOSE(LAST_NAME)), TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), ' {2,}', ' ')) LN,
           TRIM(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(REGEXP_REPLACE(TO_CHAR(COMPOSE(FIRST_NAME)), TO_CHAR(UNISTR('[\200B\200C\200D\2060\FEFF\00AD]')), ''), '[[:space:]' || TO_CHAR(UNISTR('\00A0\2007\202F\3000\2028\2029')) || ']+', ' '), '[[:cntrl:]]', ''), ' {2,}', ' ')) FN
      FROM EMR_TREATMENT)
   WHERE NVL(LN, '~') <> NVL(LAST_NAME, '~') OR NVL(FN, '~') <> NVL(FIRST_NAME, '~')
      OR REGEXP_LIKE(PATIENT_NAME_UNSIGN, TO_CHAR(UNISTR('[\0300-\036F\200B\200C\200D\2060\FEFF\00AD\00A0\3000]')))
) S
ON (T.ID = S.ID)
WHEN MATCHED THEN UPDATE SET T.LAST_NAME = S.LN, T.FIRST_NAME = S.FN, T.PATIENT_NAME_UNSIGN = S.UN;
COMMIT;

-- (2) EMR_TREATMENT: thu muc luu tep hong -> de EMR dung lai
UPDATE EMR_TREATMENT
   SET STORAGE_FOLDER_NAME = NULL
 WHERE REGEXP_LIKE(STORAGE_FOLDER_NAME, TO_CHAR(UNISTR('[\0300-\036F\200B\200C\200D\2060\FEFF\00AD\00A0\3000]'))) OR STORAGE_FOLDER_NAME LIKE '%#%';
COMMIT;

-- (3) Duong dan van ban, phien ban co '#'
UPDATE EMR_DOCUMENT
   SET LAST_VERSION_URL      = REPLACE(LAST_VERSION_URL, '#', '%23'),
       LAST_JSON_VERSION_URL = REPLACE(LAST_JSON_VERSION_URL, '#', '%23'),
       LAST_XML_VERSION_URL  = REPLACE(LAST_XML_VERSION_URL, '#', '%23')
 WHERE LAST_VERSION_URL LIKE '%#%' OR LAST_JSON_VERSION_URL LIKE '%#%' OR LAST_XML_VERSION_URL LIKE '%#%';
COMMIT;

UPDATE EMR_VERSION
   SET URL = REPLACE(URL, '#', '%23'), JSON_URL = REPLACE(JSON_URL, '#', '%23'), XML_URL = REPLACE(XML_URL, '#', '%23')
 WHERE URL LIKE '%#%' OR JSON_URL LIKE '%#%' OR XML_URL LIKE '%#%';
COMMIT;