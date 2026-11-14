DECLARE
  c_moi_nhanh   CONSTANT PLS_INTEGER := 3;
  c_pham_vi     CONSTANT PLS_INTEGER := 200000;

  v_min_id      NUMBER;
  v_tong        PLS_INTEGER := 0;
  v_dat         PLS_INTEGER := 0;
  v_truot       PLS_INTEGER := 0;
  v_app         PLS_INTEGER;
  v_tbl         PLS_INTEGER;
  v_nhanh_thieu VARCHAR2(200);
  v_lan         PLS_INTEGER;
  v_tbl_truoc   PLS_INTEGER;
  v_trigger_bat PLS_INTEGER;

  TYPE t_cap  IS RECORD (doc_id NUMBER, loginname VARCHAR2(50), nhanh VARCHAR2(20),
                         tbl_truoc PLS_INTEGER);
  TYPE t_caps IS TABLE OF t_cap INDEX BY PLS_INTEGER;
  v_caps t_caps;
BEGIN

  FOR v_lan IN 1 .. 3 LOOP
    v_tong := 0;

    IF v_lan = 1 AND c_pham_vi > 0 THEN
      SELECT NVL(MAX(ID), 0) - c_pham_vi INTO v_min_id FROM EMR_DOCUMENT;
    ELSIF v_lan = 2 AND c_pham_vi > 0 THEN
      SELECT NVL(MAX(ID), 0) - (c_pham_vi * 10) INTO v_min_id FROM EMR_DOCUMENT;
    ELSE
      v_min_id := -1;
    END IF;

    FOR r IN (SELECT DOCUMENT_ID, LOGINNAME, SOURCE_BRANCH
                FROM (SELECT V.DOCUMENT_ID, V.LOGINNAME, V.SOURCE_BRANCH,
                             ROW_NUMBER() OVER (PARTITION BY V.SOURCE_BRANCH
                                                ORDER BY V.DOCUMENT_ID DESC) RN
                        FROM V_EMR_DOC_PENDING_SRC V
                       WHERE V.DOCUMENT_ID > v_min_id)
               WHERE RN <= c_moi_nhanh) LOOP
      v_tong := v_tong + 1;
      v_caps(v_tong).doc_id    := r.DOCUMENT_ID;
      v_caps(v_tong).loginname := r.LOGINNAME;
      v_caps(v_tong).nhanh     := r.SOURCE_BRANCH;
    END LOOP;

    EXIT WHEN v_tong > 0;

    IF v_lan < 3 THEN
      DBMS_OUTPUT.PUT_LINE('Khong co mau trong pham vi hep, dang noi rong... (lan ' || v_lan || ')');
    END IF;
  END LOOP;

  IF v_tong = 0 THEN

    DECLARE
      v_co_view PLS_INTEGER;
      v_co_doc  PLS_INTEGER;
    BEGIN
      SELECT COUNT(*) INTO v_co_view FROM (SELECT 1 FROM V_EMR_DOC_PENDING_SRC WHERE ROWNUM = 1);
      SELECT COUNT(*) INTO v_co_doc  FROM (SELECT 1 FROM EMR_DOCUMENT WHERE ROWNUM = 1);

      DBMS_OUTPUT.PUT_LINE('*** BO QUA FILE NAY - khong co du lieu de doi chieu ***');
      IF v_co_doc = 0 THEN
        DBMS_OUTPUT.PUT_LINE('    Ly do: bang EMR_DOCUMENT khong co du lieu.');
      ELSIF v_co_view = 0 THEN
        DBMS_OUTPUT.PUT_LINE('    Ly do: DB nay hien khong co van ban nao dang cho ky.');
      ELSE
        DBMS_OUTPUT.PUT_LINE('    Ly do: khong lay duoc mau du view co du lieu.');
      END IF;
      DBMS_OUTPUT.PUT_LINE('    Day la phep thu, khong phai buoc cai dat. Bo qua duoc.');
      DBMS_OUTPUT.PUT_LINE('    Khi DB co du lieu that, chay lai file nay de kiem chung.');
      RETURN;
    END;
  END IF;

  SELECT LISTAGG(B, ',') WITHIN GROUP (ORDER BY B) INTO v_nhanh_thieu
    FROM (SELECT COLUMN_VALUE B FROM TABLE(SYS.ODCIVARCHAR2LIST('B1','B2','B3','B4','B5'))
           MINUS
          SELECT DISTINCT SOURCE_BRANCH
            FROM V_EMR_DOC_PENDING_SRC
           WHERE DOCUMENT_ID > v_min_id);

  IF v_nhanh_thieu IS NOT NULL THEN
    DBMS_OUTPUT.PUT_LINE('*** CANH BAO: khong co du lieu mau cho nhanh ' || v_nhanh_thieu
                         || ' -> nhanh do CHUA duoc kiem chung o moi truong nay.');
    DBMS_OUTPUT.PUT_LINE('    Noi rong c_pham_vi (dat = 0 de soi toan bo) roi chay lai.');
  END IF;

  FOR i IN 1 .. v_tong LOOP
    SELECT COUNT(*) INTO v_tbl_truoc
      FROM DOC_PENDING_SIGNER_EMR
     WHERE DOCUMENT_ID = v_caps(i).doc_id
       AND LOGINNAME   = v_caps(i).loginname;
    v_caps(i).tbl_truoc := v_tbl_truoc;
  END LOOP;

  SELECT COUNT(*) INTO v_trigger_bat
    FROM USER_TRIGGERS
   WHERE TRIGGER_NAME IN ('TRG_EMR_SIGN_PENDING_SYNC',
                          'TRG_EMR_DOCUMENT_PENDING_SYNC',
                          'TRG_EMR_SFU_PENDING_SYNC')
     AND STATUS = 'ENABLED';

  IF v_trigger_bat < 3 THEN
    DBMS_OUTPUT.PUT_LINE('*** LUU Y: moi co ' || v_trigger_bat || '/3 trigger ENABLED.');
    DBMS_OUTPUT.PUT_LINE('    Day la PHEP THU HAM (REFRESH_ONE co tinh dung khong), '
                         || 'CHUA phai nghiem thu he thong.');
    DBMS_OUTPUT.PUT_LINE('    Nghiem thu that la file 13 (verify) sau khi da chay 9,10,11,12.');
  END IF;

  FOR i IN 1 .. v_tong LOOP
    PKG_EMR_PENDING_SIGNER.REFRESH_ONE(v_caps(i).doc_id);
  END LOOP;
  COMMIT;

  DBMS_OUTPUT.PUT_LINE('Da lay ' || v_tong || ' cap (van ban, user) lam mau va REFRESH_ONE xong.');
  DBMS_OUTPUT.PUT_LINE(RPAD('-', 100, '-'));
  DBMS_OUTPUT.PUT_LINE(RPAD('NHANH', 7) || RPAD('DOCUMENT_ID', 14) || RPAD('LOGINNAME', 22)
                       || RPAD('APP', 5) || RPAD('TRUOC', 7) || RPAD('SAU', 5) || 'KET QUA');
  DBMS_OUTPUT.PUT_LINE(RPAD('-', 100, '-'));

  FOR i IN 1 .. v_tong LOOP
    SELECT COUNT(*) INTO v_app FROM (
      SELECT ID AS DOCUMENT_ID
        FROM EMR_DOCUMENT
       WHERE NEXT_SIGNER = v_caps(i).loginname
         AND ID = v_caps(i).doc_id
         AND REJECTER IS NULL
         AND (IS_DELETE IS NULL OR IS_DELETE = 0)
         AND (COUNT_RESIGN_FAILED IS NULL OR COUNT_RESIGN_FAILED <= 0)
      UNION ALL
      SELECT D.ID
        FROM EMR_DOCUMENT D
        JOIN EMR_SIGN S ON S.DOCUMENT_ID = D.ID
       WHERE S.LOGINNAME = v_caps(i).loginname
         AND D.ID = v_caps(i).doc_id
         AND D.IS_SIGN_PARALLEL = 1
         AND D.REJECTER IS NULL
         AND (D.IS_DELETE IS NULL OR D.IS_DELETE = 0)
         AND (D.COUNT_RESIGN_FAILED IS NULL OR D.COUNT_RESIGN_FAILED <= 0)
         AND (S.SIGN_TIME IS NULL OR S.IS_SIGNING = 1)
      UNION ALL
      SELECT D.ID
        FROM EMR_DOCUMENT D
        JOIN EMR_SIGN S ON S.DOCUMENT_ID = D.ID
       WHERE S.LOGINNAME = v_caps(i).loginname
         AND D.ID = v_caps(i).doc_id
         AND S.IS_SIGNING = 1
         AND D.IS_MULTI_SIGN = 1
         AND D.REJECTER IS NULL
         AND (D.IS_DELETE IS NULL OR D.IS_DELETE = 0)
         AND (D.COUNT_RESIGN_FAILED IS NULL OR D.COUNT_RESIGN_FAILED <= 0)
      UNION ALL
      SELECT S.DOCUMENT_ID
        FROM EMR_SIGN_FLOW_USER F
        JOIN EMR_SIGN S ON S.ID = F.SIGN_ID
        JOIN EMR_DOCUMENT D ON D.ID = S.DOCUMENT_ID
       WHERE F.LOGINNAME = v_caps(i).loginname
         AND D.ID = v_caps(i).doc_id
         AND F.IS_ACTIVE = 1
         AND D.NEXT_FLOW_ID = S.ID
         AND D.REJECTER IS NULL
         AND (D.IS_DELETE IS NULL OR D.IS_DELETE = 0)
         AND (D.COUNT_RESIGN_FAILED IS NULL OR D.COUNT_RESIGN_FAILED <= 0)
      UNION ALL
      SELECT S.DOCUMENT_ID
        FROM EMR_SIGN_FLOW_USER F
        JOIN EMR_SIGN S ON S.ID = F.SIGN_ID
        JOIN EMR_DOCUMENT D ON D.ID = S.DOCUMENT_ID
       WHERE F.LOGINNAME = v_caps(i).loginname
         AND D.ID = v_caps(i).doc_id
         AND F.IS_ACTIVE = 1
         AND D.IS_SIGN_PARALLEL = 1
         AND D.REJECTER IS NULL
         AND (D.IS_DELETE IS NULL OR D.IS_DELETE = 0)
         AND (D.COUNT_RESIGN_FAILED IS NULL OR D.COUNT_RESIGN_FAILED <= 0)
         AND (S.SIGN_TIME IS NULL OR S.IS_SIGNING = 1)
    );

    SELECT COUNT(*) INTO v_tbl
      FROM DOC_PENDING_SIGNER_EMR
     WHERE DOCUMENT_ID = v_caps(i).doc_id
       AND LOGINNAME   = v_caps(i).loginname;

    IF (v_app > 0 AND v_tbl = 1) OR (v_app = 0 AND v_tbl = 0) THEN
      v_dat := v_dat + 1;
      DBMS_OUTPUT.PUT_LINE(RPAD(v_caps(i).nhanh, 7) || RPAD(v_caps(i).doc_id, 14)
                           || RPAD(v_caps(i).loginname, 22) || RPAD(v_app, 5)
                           || RPAD(v_caps(i).tbl_truoc, 7) || RPAD(v_tbl, 5) || 'DAT');
    ELSE
      v_truot := v_truot + 1;
      DBMS_OUTPUT.PUT_LINE(RPAD(v_caps(i).nhanh, 7) || RPAD(v_caps(i).doc_id, 14)
                           || RPAD(v_caps(i).loginname, 22) || RPAD(v_app, 5)
                           || RPAD(v_caps(i).tbl_truoc, 7) || RPAD(v_tbl, 5)
                           || '*** TRUOT *** '
                           || CASE WHEN v_tbl = 0 THEN 'THIEU o bang chieu'
                                   WHEN v_app = 0 THEN 'THUA o bang chieu'
                                   ELSE 'so dong sai (phai la 1)' END);
    END IF;
  END LOOP;

  DBMS_OUTPUT.PUT_LINE(RPAD('-', 100, '-'));
  DBMS_OUTPUT.PUT_LINE('TONG: ' || v_tong || ' cap | DAT: ' || v_dat || ' | TRUOT: ' || v_truot);

  IF v_truot > 0 THEN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('*** KHONG DAT: TRUOT ' || v_truot || '/' || v_tong || ' cap.');
    DBMS_OUTPUT.PUT_LINE('    Ban dich 5 nhanh SAI. DUNG LAI, khong chay tiep file 9,10,11 (trigger).');
    RETURN;
  END IF;
  DBMS_OUTPUT.PUT_LINE('PHAN A: DAT - REFRESH_ONE tinh DUNG tren ' || v_tong || ' cap mau.');
  DBMS_OUTPUT.PUT_LINE('Cot TRUOC = 0 nghia la bang chieu CHUA co du lieu do (binh thuong neu chua backfill).');
END;
/

