DECLARE
  c_co_mau  CONSTANT PLS_INTEGER := 2000;
  v_ids     SYS.ODCINUMBERLIST := SYS.ODCINUMBERLIST();
  v_thieu   PLS_INTEGER := 0;
  v_thua    PLS_INTEGER := 0;
  v_thieu_toan_bang PLS_INTEGER := 0;
  v_thua_toan_bang  PLS_INTEGER := 0;
BEGIN
  SELECT DOCUMENT_ID BULK COLLECT INTO v_ids
    FROM (SELECT DOCUMENT_ID
            FROM (SELECT DISTINCT DOCUMENT_ID
                    FROM V_EMR_DOC_PENDING_SRC
                   ORDER BY DBMS_RANDOM.VALUE)
           WHERE ROWNUM <= c_co_mau);

  IF v_ids IS NULL OR v_ids.COUNT = 0 THEN
    DBMS_OUTPUT.PUT_LINE('Khong lay duoc mau nao - bo qua phan B.');
    RETURN;
  END IF;

  SELECT COUNT(*) INTO v_thieu_toan_bang FROM (
    SELECT DOCUMENT_ID, LOGINNAME FROM V_EMR_DOC_PENDING_SRC
    MINUS
    SELECT DOCUMENT_ID, LOGINNAME FROM DOC_PENDING_SIGNER_EMR);
  SELECT COUNT(*) INTO v_thua_toan_bang FROM (
    SELECT DOCUMENT_ID, LOGINNAME FROM DOC_PENDING_SIGNER_EMR
    MINUS
    SELECT DOCUMENT_ID, LOGINNAME FROM V_EMR_DOC_PENDING_SRC);

  DBMS_OUTPUT.PUT_LINE('--- Trang thai THUC cua bang chieu (toan bang, truoc khi dong vao) ---');
  DBMS_OUTPUT.PUT_LINE('  THIEU toan bang = ' || v_thieu_toan_bang);
  DBMS_OUTPUT.PUT_LINE('  THUA  toan bang = ' || v_thua_toan_bang);
  IF v_thieu_toan_bang > 0 THEN
    DBMS_OUTPUT.PUT_LINE('  -> Binh thuong neu CHUA chay file 9 (backfill).');
    DBMS_OUTPUT.PUT_LINE('     Nghiem thu that la file 10, sau khi da chay 6,7,8,9.');
  END IF;
  DBMS_OUTPUT.PUT_LINE('');

  FOR i IN 1 .. v_ids.COUNT LOOP
    PKG_EMR_PENDING_SIGNER.REFRESH_ONE(v_ids(i));
  END LOOP;
  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Da REFRESH_ONE ' || v_ids.COUNT || ' van ban lam mau.');

  SELECT COUNT(*) INTO v_thieu FROM (
    SELECT DOCUMENT_ID, LOGINNAME FROM V_EMR_DOC_PENDING_SRC
     WHERE DOCUMENT_ID IN (SELECT COLUMN_VALUE FROM TABLE(v_ids))
    MINUS
    SELECT DOCUMENT_ID, LOGINNAME FROM DOC_PENDING_SIGNER_EMR
     WHERE DOCUMENT_ID IN (SELECT COLUMN_VALUE FROM TABLE(v_ids)));

  SELECT COUNT(*) INTO v_thua FROM (
    SELECT DOCUMENT_ID, LOGINNAME FROM DOC_PENDING_SIGNER_EMR
     WHERE DOCUMENT_ID IN (SELECT COLUMN_VALUE FROM TABLE(v_ids))
    MINUS
    SELECT DOCUMENT_ID, LOGINNAME FROM V_EMR_DOC_PENDING_SRC
     WHERE DOCUMENT_ID IN (SELECT COLUMN_VALUE FROM TABLE(v_ids)));

  DBMS_OUTPUT.PUT_LINE('THIEU = ' || v_thieu || ' | THUA = ' || v_thua);

  IF v_thieu > 0 OR v_thua > 0 THEN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('*** KHONG DAT: THIEU=' || v_thieu || ', THUA=' || v_thua || ' tren mau.');
    DBMS_OUTPUT.PUT_LINE('    DUNG LAI, khong chay tiep file 9,10,11 (trigger).');
    RETURN;
  END IF;

  DBMS_OUTPUT.PUT_LINE('PHAN B: DAT - REFRESH_ONE tinh DUNG tren ' || v_ids.COUNT || ' van ban mau.');
  DBMS_OUTPUT.PUT_LINE('');
  DBMS_OUTPUT.PUT_LINE('=== Ban dich 5 nhanh va REFRESH_ONE DA DUOC KIEM CHUNG. ===');
  DBMS_OUTPUT.PUT_LINE('=== Buoc tiep: file 9,10,11 (trigger) -> 9 (backfill) -> 10 (verify). ===');
END;
/