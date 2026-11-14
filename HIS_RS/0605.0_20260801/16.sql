-- =============================================================================
-- 16.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 3B
-- Ngay   : 2026-07-28
--
-- MUC DICH: sinh san cac cau SUM() de CHUP BASELINE TIEN truoc khi sua.
--           File nay khong tu chay SUM - no SINH RA cau SQL cho ban chay.
--
-- VI SAO CAN: cac cot ao VIR_* la COT TIEN (phan benh nhan BHYT phai tra...).
-- Khi drop roi add lai, neu bieu thuc lech du mot ky tu thi tien SAI tren toan
-- he thong va KHONG CO LOI NAO BAO. Doi chieu do dai bieu thuc (15.sql) chi
-- chung minh giong nhau ve VAN BAN. Doi chieu SUM() moi chung minh giong nhau
-- ve NGHIA. Phai co ca hai.
--
-- CACH DUNG:
--   1. Chay file nay -> no in ra cac cau SELECT COUNT(*), SUM(...).
--   2. THEM WHERE loc theo ngay (vi du 3 thang gan nhat) - dung quet ca bang.
--      Can du nhieu dong de co suc chung minh, nhung dung quet toan bo.
--   3. Chay cau do TRUOC khi sua. GHI LAI cac con so.
--   4. Sau khi add lai cot ao, chay Y NGUYEN cau do voi Y NGUYEN dieu kien ngay.
--      Ba con so phai TRUNG KHIT. Lech mot dong = bieu thuc add lai sai.
--
-- VI DU THAT (HIS_RS, 2026-07-28):
--   SELECT COUNT(*), SUM(VIR_PATIENT_PRICE_BHYT), SUM(VIR_TOTAL_PATIENT_PRICE_BHYT)
--   FROM   HIS_RS.HIS_SERE_SERV
--   WHERE  TDL_INTRUCTION_DATE >= 20260501000000;
--   Truoc: 3630 / 254768371.4147 / 286195116.1512
--   Sau  : 3630 / 254768371.4147 / 286195116.1512   -> trung khit, dat.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
-- BAT BUOC chay bang "Run Script" (F5).
--
-- LUU Y: file nay chi liet ke cot ao kieu NUMBER ten VIR%. Neu 15.sql tim ra cot
--        ao kieu khac (ten khac, hoac kieu VARCHAR2) thi phai tu them cau doi
--        chieu cho no - vi du so dong khac 0 va mot vai gia tri mau.
-- =============================================================================

BEGIN
  DBMS_OUTPUT.ENABLE(NULL);
END;
/

DECLARE
  v_hits PLS_INTEGER := 0;
BEGIN
  DBMS_OUTPUT.PUT_LINE('--- Cau doi chieu baseline (chay TRUOC va SAU khi sua) ---');
  DBMS_OUTPUT.PUT_LINE('--- Nho THEM WHERE loc theo ngay truoc khi chay ---');
  DBMS_OUTPUT.PUT_LINE('');

  FOR c IN (SELECT owner, table_name,
                   LISTAGG(column_name, '), SUM(')
                     WITHIN GROUP (ORDER BY column_name) AS cols
            FROM   all_tab_cols
            WHERE  virtual_column = 'YES'
            AND    hidden_column  = 'NO'
            AND    data_type = 'NUMBER'
            AND    owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS',
                                 'OLAPSYS','WMSYS')
            AND    column_name LIKE 'VIR%'
            GROUP  BY owner, table_name
            ORDER  BY owner, table_name)
  LOOP
    v_hits := v_hits + 1;
    DBMS_OUTPUT.PUT_LINE('SELECT COUNT(*), SUM(' || c.cols || ') FROM ' ||
                         c.owner || '.' || c.table_name || ';');
    DBMS_OUTPUT.PUT_LINE('   -- them WHERE loc theo ngay de khong quet ca bang');
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;

  DBMS_OUTPUT.PUT_LINE('=> HET 16.sql. Sinh cau doi chieu cho ' || v_hits ||
                       ' bang co cot ao kieu NUMBER ten VIR%.');
  DBMS_OUTPUT.PUT_LINE('   Chi can chup baseline cho bang NAO co cot ao xuat'
                    || ' hien o 15.sql. Cac bang khac bo qua.');
END;
/
