CREATE OR REPLACE PACKAGE BODY PKG_EMR_PENDING_SIGNER AS

  FUNCTION NOW_NUM RETURN NUMBER IS
  BEGIN
    RETURN TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS'));
  END NOW_NUM;

  FUNCTION CHANGED(p_old IN VARCHAR2, p_new IN VARCHAR2) RETURN BOOLEAN IS
  BEGIN
    IF p_old IS NULL AND p_new IS NULL THEN
      RETURN FALSE;
    ELSIF p_old IS NULL OR p_new IS NULL THEN
      RETURN TRUE;
    ELSE
      RETURN p_old <> p_new;
    END IF;
  END CHANGED;

  FUNCTION CHANGED(p_old IN NUMBER, p_new IN NUMBER) RETURN BOOLEAN IS
  BEGIN
    IF p_old IS NULL AND p_new IS NULL THEN
      RETURN FALSE;
    ELSIF p_old IS NULL OR p_new IS NULL THEN
      RETURN TRUE;
    ELSE
      RETURN p_old <> p_new;
    END IF;
  END CHANGED;

  PROCEDURE ADD_ID(p_ids IN OUT NOCOPY T_ID_TAB, p_id IN NUMBER) IS
  BEGIN
    IF p_id IS NULL THEN
      RETURN;
    END IF;

    p_ids(LPAD(TO_CHAR(p_id), 38, '0')) := p_id;
  END ADD_ID;

  PROCEDURE REFRESH_ONE(p_document_id IN NUMBER) IS
    v_lock NUMBER;
    v_now  NUMBER := NOW_NUM;
  BEGIN
    IF p_document_id IS NULL THEN
      RETURN;
    END IF;

    BEGIN
      SELECT ID INTO v_lock
        FROM EMR_DOCUMENT
       WHERE ID = p_document_id
         FOR UPDATE;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN

        DELETE FROM DOC_PENDING_SIGNER_EMR WHERE DOCUMENT_ID = p_document_id;
        RETURN;
    END;

    DELETE FROM DOC_PENDING_SIGNER_EMR WHERE DOCUMENT_ID = p_document_id;

    INSERT INTO DOC_PENDING_SIGNER_EMR
      (DOCUMENT_ID, LOGINNAME, DOCUMENT_CREATE_DATE, SOURCE_BRANCH, REFRESH_TIME)
    SELECT X.DOCUMENT_ID,
           X.LOGINNAME,
           MAX(X.DOCUMENT_CREATE_DATE),
           LISTAGG(X.SOURCE_BRANCH, ',') WITHIN GROUP (ORDER BY X.SOURCE_BRANCH),
           v_now
      FROM (SELECT DISTINCT DOCUMENT_ID, LOGINNAME, DOCUMENT_CREATE_DATE, SOURCE_BRANCH
              FROM V_EMR_DOC_PENDING_SRC
             WHERE DOCUMENT_ID = p_document_id) X
     GROUP BY X.DOCUMENT_ID, X.LOGINNAME;
  END REFRESH_ONE;

  PROCEDURE REFRESH_DOCS(p_ids IN T_ID_TAB) IS
    v_key VARCHAR2(40);
  BEGIN
    v_key := p_ids.FIRST;
    WHILE v_key IS NOT NULL LOOP
      REFRESH_ONE(p_ids(v_key));
      v_key := p_ids.NEXT(v_key);
    END LOOP;
  END REFRESH_DOCS;

  PROCEDURE REBUILD_RANGE(p_from_id IN NUMBER, p_to_id IN NUMBER) IS
    v_now NUMBER := NOW_NUM;
  BEGIN
    DELETE FROM DOC_PENDING_SIGNER_EMR
     WHERE DOCUMENT_ID BETWEEN p_from_id AND p_to_id;

    INSERT INTO DOC_PENDING_SIGNER_EMR
      (DOCUMENT_ID, LOGINNAME, DOCUMENT_CREATE_DATE, SOURCE_BRANCH, REFRESH_TIME)
    SELECT X.DOCUMENT_ID,
           X.LOGINNAME,
           MAX(X.DOCUMENT_CREATE_DATE),
           LISTAGG(X.SOURCE_BRANCH, ',') WITHIN GROUP (ORDER BY X.SOURCE_BRANCH),
           v_now
      FROM (SELECT DISTINCT DOCUMENT_ID, LOGINNAME, DOCUMENT_CREATE_DATE, SOURCE_BRANCH
              FROM V_EMR_DOC_PENDING_SRC
             WHERE DOCUMENT_ID BETWEEN p_from_id AND p_to_id) X
     GROUP BY X.DOCUMENT_ID, X.LOGINNAME;

    COMMIT;
  END REBUILD_RANGE;

  PROCEDURE REBUILD_RECENT(p_days IN NUMBER DEFAULT 3, p_chunk IN NUMBER DEFAULT 200) IS
    TYPE T_ID_NT IS TABLE OF NUMBER(19);
    v_bound NUMBER := TO_NUMBER(TO_CHAR(TRUNC(SYSDATE) - NVL(p_days, 3), 'YYYYMMDD')) * 1000000;
    v_ids   T_ID_NT;
    v_chunk PLS_INTEGER := GREATEST(1, NVL(p_chunk, 200));
    v_now   NUMBER;
    v_lo    PLS_INTEGER;
    v_hi    PLS_INTEGER;
    v_cum   SYS.ODCINUMBERLIST;
    v_n     PLS_INTEGER := 0;
  BEGIN
    DBMS_OUTPUT.PUT_LINE('REBUILD_RECENT tu CREATE_DATE >= ' || v_bound
                         || ', chunk = ' || v_chunk
                         || ', luc ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS'));

    SELECT ID BULK COLLECT INTO v_ids
      FROM EMR_DOCUMENT
     WHERE CREATE_DATE >= v_bound
     ORDER BY ID;

    IF v_ids IS NULL OR v_ids.COUNT = 0 THEN
      DBMS_OUTPUT.PUT_LINE('REBUILD_RECENT: khong co van ban nao trong cua so.');
      RETURN;
    END IF;

    DBMS_OUTPUT.PUT_LINE('So van ban phai tinh lai: ' || v_ids.COUNT);

    IF v_chunk = 1 THEN
      FOR i IN 1 .. v_ids.COUNT LOOP
        REFRESH_ONE(v_ids(i));
        v_n := v_n + 1;
        IF MOD(v_n, 500) = 0 THEN
          COMMIT;
        END IF;
      END LOOP;
      COMMIT;
    ELSE
      v_lo := 1;
      WHILE v_lo <= v_ids.COUNT LOOP
        v_hi := LEAST(v_lo + v_chunk - 1, v_ids.COUNT);
        v_now := NOW_NUM;

        v_cum := SYS.ODCINUMBERLIST();
        v_cum.EXTEND(v_hi - v_lo + 1);
        FOR i IN v_lo .. v_hi LOOP
          v_cum(i - v_lo + 1) := v_ids(i);
        END LOOP;

        DELETE FROM DOC_PENDING_SIGNER_EMR
         WHERE DOCUMENT_ID IN (SELECT COLUMN_VALUE FROM TABLE(v_cum));

        INSERT INTO DOC_PENDING_SIGNER_EMR
          (DOCUMENT_ID, LOGINNAME, DOCUMENT_CREATE_DATE, SOURCE_BRANCH, REFRESH_TIME)
        SELECT X.DOCUMENT_ID,
               X.LOGINNAME,
               MAX(X.DOCUMENT_CREATE_DATE),
               LISTAGG(X.SOURCE_BRANCH, ',') WITHIN GROUP (ORDER BY X.SOURCE_BRANCH),
               v_now
          FROM (SELECT DISTINCT V.DOCUMENT_ID, V.LOGINNAME, V.DOCUMENT_CREATE_DATE, V.SOURCE_BRANCH
                  FROM V_EMR_DOC_PENDING_SRC V
                 WHERE V.DOCUMENT_ID IN (SELECT COLUMN_VALUE FROM TABLE(v_cum))) X
         GROUP BY X.DOCUMENT_ID, X.LOGINNAME;

        COMMIT;
        v_n := v_n + (v_hi - v_lo + 1);
        v_lo := v_hi + 1;
      END LOOP;
    END IF;

    DBMS_OUTPUT.PUT_LINE('REBUILD_RECENT xong: ' || v_n || ' van ban, luc '
                         || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS'));
  END REBUILD_RECENT;

  PROCEDURE REBUILD_FULL(p_batch_size IN NUMBER DEFAULT 50000) IS
    TYPE T_BOUND  IS RECORD (LO NUMBER, HI NUMBER);
    TYPE T_BOUNDS IS TABLE OF T_BOUND INDEX BY PLS_INTEGER;
    v_bounds T_BOUNDS;
    v_i      PLS_INTEGER := 0;
    v_size   NUMBER := NVL(p_batch_size, 50000);
  BEGIN
    DBMS_OUTPUT.PUT_LINE('REBUILD_FULL bat dau luc ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS'));

    FOR b IN (SELECT MIN(ID) LO, MAX(ID) HI
                FROM (SELECT ID, CEIL(ROW_NUMBER() OVER (ORDER BY ID) / v_size) GRP
                        FROM EMR_DOCUMENT)
               GROUP BY GRP
               ORDER BY GRP) LOOP
      v_i := v_i + 1;
      v_bounds(v_i).LO := b.LO;
      v_bounds(v_i).HI := b.HI;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('So lo phai chay: ' || v_i);

    FOR i IN 1 .. v_i LOOP
      REBUILD_RANGE(v_bounds(i).LO, v_bounds(i).HI);
      DBMS_OUTPUT.PUT_LINE('  lo ' || i || ' / ' || v_i
                           || ' (id ' || v_bounds(i).LO || ' .. ' || v_bounds(i).HI
                           || ') xong luc ' || TO_CHAR(SYSDATE, 'HH24:MI:SS'));
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('REBUILD_FULL xong luc ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS'));
  END REBUILD_FULL;

END PKG_EMR_PENDING_SIGNER;
/

