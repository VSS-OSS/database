-- =============================================================================
-- 20.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 4 + 4B
-- Ngay   : 2026-07-28
--
-- MUC DICH: FUNCTION-BASED INDEX tren cot so the.
--
-- FBI la nguon thu hai cua ORA-54031: Oracle hien thuc hoa moi FBI bang mot
-- VIRTUAL COLUMN AN ten SYS_NCxxxxx$. Khong drop duoc cot an do truc tiep -
-- phai DROP INDEX, roi cot an bien theo.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
--
-- TAI SAO PHAI PL/SQL:
--   DBA_IND_EXPRESSIONS.COLUMN_EXPRESSION la kieu LONG (KHONG phai VARCHAR2 -
--   day la cho de nham nhat). Loc bang SQL se an ORA-00932 "expected CHAR got
--   LONG". Lan 2026-07-28 da an dung loi nay.
--
-- BAT BUOC chay bang "Run Script" (F5).
--
-- KY VONG: 0 dong tren HIS_RS.
--   Tren HIS_SERE_SERV co 2 FBI - HIS_SERE_SERV_INDEX33 ON ("IS_NO_EXECUTE", 1)
--   va HIS_SERE_SERV_INDEX34 ON ("IS_DELETE", 1) - nhung ca hai build tren
--   HANG SO 1 (cot an SYS_NC00155$ = 1), KHONG lien quan so the.
--   => DUNG DROP OAN 2 index nay. Chung khong chan gi.
-- =============================================================================

BEGIN
  DBMS_OUTPUT.ENABLE(NULL);
END;
/

DECLARE
  v_expr VARCHAR2(32767);
  v_hits PLS_INTEGER := 0;
BEGIN
  DBMS_OUTPUT.PUT_LINE('--- Function-based index tren cot so the ---');
  FOR i IN (SELECT i.owner, i.table_name, i.index_name, i.index_type, i.status,
                   ie.column_position, ie.column_expression
            FROM   all_indexes i
                   JOIN all_ind_expressions ie
                     ON  ie.index_owner = i.owner
                     AND ie.index_name  = i.index_name
            WHERE  i.index_type LIKE 'FUNCTION-BASED%'
            AND    i.owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS',
                                   'OLAPSYS','WMSYS')
            ORDER  BY i.owner, i.table_name, i.index_name, ie.column_position)
  LOOP
    BEGIN
      v_expr := i.column_expression;
    EXCEPTION WHEN OTHERS THEN
      v_expr := NULL;
    END;

    IF v_expr IS NOT NULL
       AND (   UPPER(v_expr) LIKE '%HEIN_CARD%'
            OR UPPER(v_expr) LIKE '%BHYT_NUMBER%'
            OR UPPER(v_expr) LIKE '%MA_THE%')
    THEN
      v_hits := v_hits + 1;
      DBMS_OUTPUT.PUT_LINE(i.owner || '.' || i.table_name || '  ' ||
                           i.index_name || '  [' || i.status || ']  pos=' ||
                           i.column_position);
      DBMS_OUTPUT.PUT_LINE('    ' || v_expr);
      DBMS_OUTPUT.PUT_LINE('    >>> DROP INDEX truoc MODIFY, tao lai sau.');
      DBMS_OUTPUT.PUT_LINE('    >>> LAY DDL bang phan 4B ben duoi TRUOC KHI drop.');
    END IF;
  END LOOP;

  DBMS_OUTPUT.PUT_LINE('=> HET 20.sql. Tong: ' || v_hits || ' FBI phai xu ly.');
  DBMS_OUTPUT.PUT_LINE('   Tren HIS_SERE_SERV ket qua la 0: 2 FBI o day build'
                    || ' tren HANG SO 1, khong lien quan. Dung drop oan.');
  DBMS_OUTPUT.PUT_LINE('   Thay dong "HET 20.sql" nghia la file da chay xong.');
END;


-- =============================================================================
-- 4B. LAY DDL DAY DU CUA FBI - lam TRUOC KHI DROP, khong co duong lui.
--
-- Drop roi moi nho ra thi khong dung lai chinh xac duoc nua: tablespace,
-- unique/non-unique, thu tu cot, PCTFREE, storage clause deu mat.
-- GET_DDL tra CLOB nen khong bi cat.
--
-- Day la cho thu hai bat buoc hai luot (cai kia la 19.sql), vi phai dien ten
-- index lay tu ket qua ben tren.
--
-- Dien ten index va owner roi bo comment:
--
-- SET LONG 2000000
-- SET LONGCHUNKSIZE 200000
-- SET PAGESIZE 0
-- SELECT DBMS_METADATA.GET_DDL('INDEX','<TEN_INDEX>','<OWNER>') FROM dual;
--
-- LUU Y KHI TAO LAI INDEX tren bang lon:
--   - Them ONLINE de khong chan DML (CAN Enterprise Edition).
--   - Co the them PARALLEL n cho nhanh, NHUNG SAU DO PHAI tra ve:
--         ALTER INDEX <OWNER>.<TEN> NOPARALLEL;
--     De sot degree > 1 se lam optimizer doi ke hoach truy van tren CA HE THONG.
--     Day la bay kinh dien, dung bo qua.
--   - Neu da dung app truoc khi sua thi khong can ONLINE.
--   - Kiem tra sau khi tao lai: STATUS = 'VALID', va voi FBI kiem them
--     DBA_INDEXES.FUNCIDX_STATUS = 'ENABLED'.
-- =============================================================================
