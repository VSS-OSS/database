DECLARE
  v_thieu PLS_INTEGER;
  v_thua  PLS_INTEGER;
  v_tong  PLS_INTEGER;
BEGIN
  SELECT COUNT(*) INTO v_thieu FROM (
    SELECT DOCUMENT_ID, LOGINNAME FROM V_EMR_DOC_PENDING_SRC
    MINUS
    SELECT DOCUMENT_ID, LOGINNAME FROM DOC_PENDING_SIGNER_EMR);

  SELECT COUNT(*) INTO v_thua FROM (
    SELECT DOCUMENT_ID, LOGINNAME FROM DOC_PENDING_SIGNER_EMR
    MINUS
    SELECT DOCUMENT_ID, LOGINNAME FROM V_EMR_DOC_PENDING_SRC);

  SELECT COUNT(*) INTO v_tong FROM DOC_PENDING_SIGNER_EMR;

  DBMS_OUTPUT.PUT_LINE('So dong bang chieu : ' || v_tong);
  DBMS_OUTPUT.PUT_LINE('THIEU              : ' || v_thieu);
  DBMS_OUTPUT.PUT_LINE('THUA               : ' || v_thua);

  IF v_tong = 0 THEN
    IF v_thieu = 0 THEN
      DBMS_OUTPUT.PUT_LINE('Bang chieu rong va view cung rong: DB nay khong co van ban cho ky.');
      DBMS_OUTPUT.PUT_LINE('Khong co gi de nghiem thu. Bo qua duoc.');
      RETURN;
    END IF;
    DBMS_OUTPUT.PUT_LINE('*** CANH BAO NANG: BANG CHIEU RONG nhung view co ' || v_thieu || ' dong.');
    DBMS_OUTPUT.PUT_LINE('    Gan nhu chac chan CHUA chay file 12 (backfill).');
    DBMS_OUTPUT.PUT_LINE('    KHONG DUOC bat cau hinh sang 1 luc nay - user se mat van ban cho ky.');
    RETURN;
  END IF;

  IF v_thieu > 0 OR v_thua > 0 THEN
    DBMS_OUTPUT.PUT_LINE('*** VERIFY KHONG DAT: THIEU=' || v_thieu || ', THUA=' || v_thua);
    DBMS_OUTPUT.PUT_LINE('    Cach xu ly: chay lai file 12 (backfill), van lech thi bao lai.');
    DBMS_OUTPUT.PUT_LINE('    KHONG DUOC bat cau hinh sang 1 khi con lech.');
    FOR r IN (SELECT V.SOURCE_BRANCH, COUNT(*) AS SO_DONG
                FROM V_EMR_DOC_PENDING_SRC V
               WHERE NOT EXISTS (SELECT 1 FROM DOC_PENDING_SIGNER_EMR P
                                  WHERE P.DOCUMENT_ID = V.DOCUMENT_ID
                                    AND P.LOGINNAME   = V.LOGINNAME)
               GROUP BY V.SOURCE_BRANCH
               ORDER BY 2 DESC) LOOP
      DBMS_OUTPUT.PUT_LINE('    Nhanh ' || r.SOURCE_BRANCH || ': thieu ' || r.SO_DONG || ' dong');
    END LOOP;
    RETURN;
  END IF;

  DBMS_OUTPUT.PUT_LINE('VERIFY DAT (THIEU=0, THUA=0). Duoc phep chay file 14.');
END;
/