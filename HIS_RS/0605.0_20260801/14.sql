-- =============================================================================
-- 14.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 2
-- Ngay   : 2026-07-28
--
-- MUC DICH: *** CHECK CONSTRAINT RANG BUOC DO DAI = 15 - BAY HAU-WIDEN ***
--
-- Hom nay the 17 ky tu bi tu choi bang ORA-12899 ngay tai cot. Sau khi noi cot
-- len 17, loi CHUYEN sang ORA-02290 tai constraint. Migration chay xong, khong
-- bao loi, nhin nhu THANH CONG - ma he thong VAN reject 100% the 17 ky tu.
-- => Moi dong file nay tra ve la mot constraint PHAI DROP TRUOC khi MODIFY cot.
--
-- DA BIET truoc it nhat 5 cai, chua cai nao tung bi DROP:
--     MPI_ACCOUNT_CHK2   (MPI_RS)    HID_PERSON_CHK3    (HID_RS)
--     HID_CITIZEN_CHK3   (HID_RS)    DKK_REGISTER_CHK2  (DKK_RS)
--     CDK_REGISTER_CHK2  (CDK_RS)
-- deu dang LENGTH(TRIM(<cot>)) = 15.  HIS_RS khong co cai nao.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
--
-- CACH CHAY (SQL Developer):
--     1. View -> Dbms Output -> bam dau + xanh, chon connection nay
--     2. Chay ca file bang F5 (Run Script), KHONG dung Ctrl+Enter
--   (DBeaver: bat icon "Server Output" tren toolbar, chay bang Alt+X)
--
-- KIEM TRA DO PHU - QUAN TRONG:
--   ALL_CONSTRAINTS chi thay bang minh co quyen. Neu ket qua KHONG du 5 cai da
--   biet o tren -> ban dang THIEU QUYEN, khong phai DB sach. Xin DBA cap
--   GRANT SELECT_CATALOG_ROLE roi doi all_constraints -> dba_constraints.
--   In "Tong: 0" ma thieu quyen thi nhin y het "khong co gi phai lam".
--
-- TAI SAO PL/SQL CHU KHONG SQL THUAN:
--   ALL_CONSTRAINTS.SEARCH_CONDITION la kieu LONG - khong dung duoc trong
--   WHERE / UPPER() / ORDER BY (ORA-00932), va luoi ket qua cat bot khong bao.
--   Cach an toan: gan LONG vao VARCHAR2(32767) trong vong lap roi DBMS_OUTPUT.
-- =============================================================================

BEGIN
  DBMS_OUTPUT.ENABLE(NULL);   -- NULL = unlimited
END;
/

DECLARE
  v_cond VARCHAR2(32767);
  v_hits PLS_INTEGER := 0;
BEGIN
  DBMS_OUTPUT.PUT_LINE('--- CHECK constraint co rang buoc do dai so the ---');

  FOR c IN (SELECT owner, table_name, constraint_name, status, deferrable,
                   search_condition
            FROM   all_constraints
            WHERE  constraint_type = 'C'
            AND    owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS',
                                 'OLAPSYS','WMSYS','DBSNMP','APPQOSSYS',
                                 'OUTLN','ORDSYS','ORDDATA','LBACSYS',
                                 'DVSYS','AUDSYS')
            AND    table_name NOT LIKE 'BIN$%'
            ORDER  BY owner, table_name, constraint_name)
  LOOP
    BEGIN
      v_cond := c.search_condition;
    EXCEPTION WHEN OTHERS THEN
      v_cond := NULL;   -- bo qua constraint co dieu kien dai qua 32760
    END;

    IF v_cond IS NOT NULL
       AND UPPER(v_cond) LIKE '%LENGTH%'
       AND (   UPPER(v_cond) LIKE '%HEIN_CARD%'
            OR UPPER(v_cond) LIKE '%BHYT_NUMBER%'
            OR UPPER(v_cond) LIKE '%THE_BHYT%'
            OR UPPER(v_cond) LIKE '%MA_THE%'
            OR UPPER(v_cond) LIKE '%CARD_CODE%')
    THEN
      v_hits := v_hits + 1;
      DBMS_OUTPUT.PUT_LINE(c.owner || '.' || c.table_name || '  ' ||
                           c.constraint_name || '  [' || c.status || ']');
      DBMS_OUTPUT.PUT_LINE('    ' || v_cond);
      DBMS_OUTPUT.PUT_LINE('    >>> DROP truoc khi MODIFY. Neu con muon giu rule,'
                        || ' re-add dang LENGTH(...) IN (10,15,17).');
    END IF;
  END LOOP;

  DBMS_OUTPUT.PUT_LINE('=> HET 14.sql. Tong: ' || v_hits ||
                       ' constraint phai xu ly.');
  DBMS_OUTPUT.PUT_LINE('   (da biet truoc it nhat 5: MPI_ACCOUNT_CHK2,'
                    || ' HID_PERSON_CHK3, HID_CITIZEN_CHK3, DKK_REGISTER_CHK2,'
                    || ' CDK_REGISTER_CHK2)');
  DBMS_OUTPUT.PUT_LINE('   KHONG thay dong "HET 14.sql" = SERVEROUTPUT chua bat,'
                    || ' KHONG phai la khong co constraint nao.');
END;
/