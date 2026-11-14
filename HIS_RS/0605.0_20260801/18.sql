-- =============================================================================
-- 18.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 3D
-- Ngay   : 2026-07-28
--
-- MUC DICH: *** CAI GI DANG THAM CHIEU COT AO *** - cau hoi NGUOC.
--
-- 15.sql tra loi "cot ao nao doc so the". File nay tra loi cau nguoc lai:
-- "cai gi dang doc cot ao do" - tuc nhung thu se CHET trong khoang thoi gian
-- cot ao bi drop. Va day la cau hoi ALL_DEPENDENCIES KHONG tra loi duoc:
-- no o muc OBJECT, khong phai muc COT.
--
-- In ra 2 phan:
--   (i)  VIEW dang phoi cot ao -> se INVALID suot ca cua so drop va KHONG
--        revalidate duoc cho den khi add lai. Ngay 2026-07-28 chinh 20 view
--        HIS_RS nay chet, trong do co V_HIS_SERE_SERV la view loi -> app dung.
--   (ii) TRIGGER nhac cot ao -> *** CHE DO LOI TE NHAT CUA CA DOT NANG CAP ***
--        Trigger INVALID se CHAN TOAN BO DML tren bang chu no bang ORA-04098.
--        Chet o TANG DB: restart App Pool khong cuu duoc, doi connection khong
--        cuu duoc. Neu ket qua phan (ii) > 0 thi TUYET DOI khong chay buoc drop
--        khi app dang bat.
--
-- BLOCK NAY TU SUY danh sach cot ao (chay lai logic cua 15.sql), KHONG bat ban
-- dan ten vao IN-list. Co y: mot buoc thu cong nam giua script la DUNG LOAI LOI
-- da lam sap HIS_SERE_SERV ngay 2026-07-28. Bo duoc buoc thu cong nao thi bo.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
-- BAT BUOC chay bang "Run Script" (F5).
--
-- LUU Y: DBA_TRIGGERS.TRIGGER_BODY cung la kieu LONG, tran o 32760 ky tu.
--        Trigger nao dai hon se in ra dong "KHONG DOC DUOC" - phai doc tay
--        bang DBMS_METADATA.GET_DDL('TRIGGER',...).
--
-- KY VONG:
--   (i)  bao nhieu view cung duoc - chi de biet pham vi thiet hai cua cua so.
--   (ii) 0 trigger nhac cot ao. Khac 0 la tin hieu DUNG.
-- =============================================================================

BEGIN
  DBMS_OUTPUT.ENABLE(NULL);
END;
/

DECLARE
  TYPE t_names IS TABLE OF VARCHAR2(128);
  v_vc    t_names := t_names();
  v_list  VARCHAR2(32767) := '';
  v_expr  VARCHAR2(32767);
  v_b     VARCHAR2(32767);
  v_sql   VARCHAR2(32767);
  v_row   VARCHAR2(400);
  v_cur   SYS_REFCURSOR;
  v_vir   PLS_INTEGER := 0;
  v_crd   PLS_INTEGER := 0;
  v_vw    PLS_INTEGER := 0;
BEGIN
  ----------------------------------------------------------------------------
  -- Buoc 1: tu thu thap ten cot ao co doc so the (khong dan tay)
  ----------------------------------------------------------------------------
  FOR c IN (SELECT owner, table_name, column_name, data_default
            FROM   all_tab_cols
            WHERE  virtual_column = 'YES'
            AND    hidden_column  = 'NO'
            AND    owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS',
                                 'OLAPSYS','WMSYS'))
  LOOP
    BEGIN
      v_expr := c.data_default;
    EXCEPTION WHEN OTHERS THEN
      v_expr := NULL;
    END;

    IF v_expr IS NOT NULL
       AND (   UPPER(v_expr) LIKE '%HEIN_CARD%'
            OR UPPER(v_expr) LIKE '%BHYT_NUMBER%'
            OR UPPER(v_expr) LIKE '%MA_THE%')
    THEN
      v_vc.EXTEND;
      v_vc(v_vc.COUNT) := c.column_name;
      v_list := v_list || '''' || c.column_name || '''' || ',';
      DBMS_OUTPUT.PUT_LINE('COT AO: ' || c.owner || '.' || c.table_name ||
                           '.' || c.column_name);
    END IF;
  END LOOP;

  IF v_vc.COUNT = 0 THEN
    DBMS_OUTPUT.PUT_LINE('=> HET 18.sql. Khong co cot ao nao doc so the.');
    DBMS_OUTPUT.PUT_LINE('   Doi chieu voi 15.sql: neu 15.sql CO ket qua ma day'
                      || ' khong co thi co gi sai, dung doan - bao lai.');
    RETURN;
  END IF;
  v_list := RTRIM(v_list, ',');

  ----------------------------------------------------------------------------
  -- Buoc 2 (i): VIEW nao phoi cac cot ao do
  ----------------------------------------------------------------------------
  DBMS_OUTPUT.PUT_LINE('');
  DBMS_OUTPUT.PUT_LINE('--- (i) VIEW dang phoi cot ao ---');
  v_sql := 'SELECT tc.owner || ''.'' || tc.table_name || ''  ->  '' ||'
        || '       tc.column_name '
        || 'FROM   all_tab_columns tc '
        || '       JOIN all_views vw '
        || '         ON vw.owner = tc.owner AND vw.view_name = tc.table_name '
        || 'WHERE  tc.column_name IN (' || v_list || ') '
        || 'ORDER  BY tc.owner, tc.table_name, tc.column_name';
  OPEN v_cur FOR v_sql;
  LOOP
    FETCH v_cur INTO v_row;
    EXIT WHEN v_cur%NOTFOUND;
    v_vw := v_vw + 1;
    DBMS_OUTPUT.PUT_LINE('  ' || v_row);
  END LOOP;
  CLOSE v_cur;
  DBMS_OUTPUT.PUT_LINE('  => ' || v_vw || ' view se INVALID trong cua so drop.');

  ----------------------------------------------------------------------------
  -- Buoc 2 (ii): TRIGGER nhac cot ao, hoac nhac so the
  ----------------------------------------------------------------------------
  DBMS_OUTPUT.PUT_LINE('');
  DBMS_OUTPUT.PUT_LINE('--- (ii) TRIGGER nhac cot ao / nhac so the ---');
  FOR t IN (SELECT owner, trigger_name, table_owner, table_name,
                   trigger_body, when_clause
            FROM   all_triggers
            WHERE  table_owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS',
                                       'OLAPSYS','WMSYS'))
  LOOP
    BEGIN
      v_b := UPPER(t.trigger_body) || ' ' || UPPER(NVL(t.when_clause, ' '));
    EXCEPTION WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('  KHONG DOC DUOC (>32760, dung GET_DDL): ' ||
                           t.owner || '.' || t.trigger_name);
      v_b := NULL;
    END;

    IF v_b IS NOT NULL THEN
      FOR i IN 1 .. v_vc.COUNT LOOP
        IF v_b LIKE '%' || UPPER(v_vc(i)) || '%' THEN
          v_vir := v_vir + 1;
          DBMS_OUTPUT.PUT_LINE('  COT AO!  ' || t.table_owner || '.' ||
                               t.table_name || ' -> ' || t.trigger_name ||
                               '  (' || v_vc(i) || ')');
          EXIT;
        END IF;
      END LOOP;

      IF v_b LIKE '%HEIN_CARD%' OR v_b LIKE '%BHYT_NUMBER%' THEN
        v_crd := v_crd + 1;
        DBMS_OUTPUT.PUT_LINE('  SO THE   ' || t.table_owner || '.' ||
                             t.table_name || ' -> ' || t.trigger_name);
      END IF;
    END IF;
  END LOOP;

  DBMS_OUTPUT.PUT_LINE('');
  DBMS_OUTPUT.PUT_LINE('=> HET 18.sql. trigger nhac cot ao = ' || v_vir ||
                       ' (ky vong 0), trigger nhac so the = ' || v_crd);
  DBMS_OUTPUT.PUT_LINE('   cot ao > 0 => DUNG, khong drop khi app dang bat'
                    || ' (ORA-04098 chan DML tang DB, App Pool khong cuu duoc).');
  DBMS_OUTPUT.PUT_LINE('   so the > 0 => doc tay tung trigger tim'
                    || ' VARCHAR2(15)/CHAR(15)/SUBSTR/SUBTYPE. Khong chan DDL'
                    || ' hom nay, nhung phai xong TRUOC khi cho the 17 vao.');
END;


-- =============================================================================
-- SAU KHI CHAY:
--   Phan (i) -> danh sach view se chet trong cua so. Dung de danh gia do dai
--               cua so bao tri, va de biet phai kiem lai nhung view nao sau khi
--               add lai cot ao.
--   Phan (ii) -> neu > 0 o dong "cot ao": bat buoc dung app truoc khi drop.
--                Neu > 0 o dong "so the": them viec doc trigger vao ke hoach.
-- =============================================================================
