-- =============================================================================
-- 15.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 3
-- Ngay   : 2026-07-28
--
-- MUC DICH: *** VIRTUAL COLUMN DOC SO THE - NGUYEN NHAN ORA-54031 ***
--
-- DAY LA FILE QUAN TRONG NHAT CUA CA DOT PHAT HIEN. GIU LAI OUTPUT CUA NO.
--
-- Vi sao: ngay 2026-07-28 lenh ALTER TABLE cuoi cung tren HIS_SERE_SERV fail:
--     ORA-54031: column to be dropped or modified is used in a virtual column
--                expression
-- Nguyen nhan: HIS_SERE_SERV co 14 cot ao VIR_* la COT TIEN, trong do 2 cai
-- doc HEIN_CARD_NUMBER trong phep IS NULL:
--     VIR_PATIENT_PRICE_BHYT        (943 ky tu bieu thuc)
--     VIR_TOTAL_PATIENT_PRICE_BHYT  (1069 ky tu bieu thuc)
-- Phai DROP chung -> MODIFY cot that -> ADD LAI y het tung byte.
--
-- VI SAO KHONG PRE-CHECK NAO KHAC BAT DUOC:
--   ALL_DEPENDENCIES chi ghi phu thuoc GIUA CAC OBJECT (view/package/trigger ->
--   table). Virtual column la phu thuoc TRONG LONG BANG nen KHONG xuat hien o
--   do. Phai tra rieng DBA_TAB_COLS (KHONG phai DBA_TAB_COLUMNS - cai do khong
--   thay cot an) voi virtual_column='YES'.
--
-- DA BIET se co: MPI_ACCOUNT gan nhu chac chan bi, vi no co
--     BHXH_CODE      AS SUBSTR(BHYT_NUMBER,6,10)
--     VIR_UNIQUE_BHYT AS (... concat so the ...)
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
--
-- TAI SAO PHAI PL/SQL: DBA_TAB_COLS.DATA_DEFAULT la kieu LONG. Loc bang SQL se
-- an ORA-00932, va luoi ket qua CAT BOT LONG ma khong bao gi. Voi cot tien thi
-- bieu thuc bi cat = SAI TIEN, va khong co loi nao bao. Day la che do loi te
-- nhat trong ca dot nang cap.
--
-- BAT BUOC chay bang "Run Script" (F5). SET LINESIZE 32767 la BAT BUOC chu
-- khong phai cho dep: SERVEROUTPUT ON mac dinh la FORMAT WRAPPED, ngat output
-- theo LINESIZE (mac dinh 80). File nay in ra cac cau ALTER ... ADD dai
-- ~1000-1300 ky tu; de LINESIZE nho thi chung bi ngat thanh hang chuc doan va
-- ban dan lai se sai.
--
-- KY VONG: moi dong = mot cot ao phai drop/add lai.
--          Voi HIS_RS: 2 dong (da xu ly xong 2026-07-28).
-- =============================================================================

DECLARE
  v_expr VARCHAR2(32767);
  v_hits PLS_INTEGER := 0;
BEGIN
  DBMS_OUTPUT.PUT_LINE('--- Virtual column co bieu thuc doc so the ---');
  FOR c IN (SELECT owner, table_name, column_name, hidden_column, data_default
            FROM   all_tab_cols
            WHERE  virtual_column = 'YES'
            AND    owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS',
                                 'OLAPSYS','WMSYS')
            ORDER  BY owner, table_name, internal_column_id)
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
      v_hits := v_hits + 1;
      DBMS_OUTPUT.PUT_LINE(c.owner || '.' || c.table_name || '.' ||
                           c.column_name ||
                           '   (hidden=' || c.hidden_column ||
                           ', do dai bieu thuc=' || LENGTH(v_expr) || ')');
      DBMS_OUTPUT.PUT_LINE('    ALTER TABLE ' || c.owner || '.' ||
                           c.table_name || ' ADD (' || c.column_name ||
                           ' AS (' || v_expr || '));');
      DBMS_OUTPUT.PUT_LINE('');

      -- Canh bao rieng cho kieu offset CO DINH: neu layout the 17 ky tu doi
      -- prefix thi bieu thuc nay TINH SAI ma khong co loi nao bao.
      IF REGEXP_LIKE(UPPER(v_expr), 'SUBSTR\s*\([^,]+,\s*[1-9]') THEN
        DBMS_OUTPUT.PUT_LINE('    *** CANH BAO: SUBSTR OFFSET DUONG (co dinh).');
        DBMS_OUTPUT.PUT_LINE('        Neu 2 ky tu moi cua the 17 nam o PREFIX thi'
                          || ' bieu thuc nay tinh SAI, khong exception.');
        DBMS_OUTPUT.PUT_LINE('        COS dung SUBSTR(...,-10,10) (10 ky tu CUOI)'
                          || ' - robust hon. Doi sang idiom do neu phu hop,'
                          || ' nhung do la DOI NGHIA NGHIEP VU: buoc rieng,'
                          || ' OPTIONAL, co nguoi duyet.');
        DBMS_OUTPUT.PUT_LINE('');
      END IF;
    END IF;
  END LOOP;

  DBMS_OUTPUT.PUT_LINE('=> HET 15.sql. Tong: ' || v_hits ||
                       ' cot ao phai drop/add lai.');
  DBMS_OUTPUT.PUT_LINE('   Thay dong "HET 15.sql" nghia la file da chay xong.'
                    || ' Khong thay dong nao = SERVEROUTPUT chua bat,'
                    || ' KHONG phai "khong co cot ao nao".');
  DBMS_OUTPUT.PUT_LINE('');
  DBMS_OUTPUT.PUT_LINE('   *** COPY TOAN BO OUTPUT NAY RA FILE RIENG VA GIU LAI.');
  DBMS_OUTPUT.PUT_LINE('   Day la ban DUY NHAT dung de add lai cot ao.');
  DBMS_OUTPUT.PUT_LINE('   KHONG copy tu luoi ket qua - LONG bi cat am tham.');
  DBMS_OUTPUT.PUT_LINE('   GHI LAI ca con so "do dai bieu thuc" cua tung cot:');
  DBMS_OUTPUT.PUT_LINE('   sau khi add lai phai chay lai file nay va doi chieu.');
END;


-- =============================================================================
-- SAU KHI CHAY:
--   1. Luu output ra file. Ghi lai do dai bieu thuc tung cot.
--   2. Chay 16.sql de lay baseline tien TRUOC khi sua.
--   3. Chay 17.sql, 18.sql, 19.sql - ba thu co the chan chinh lenh DROP hoac
--      lam mat thong tin khi add lai.
--   4. Bieu thuc chi tham chieu cot cua CHINH bang no, nen cot ao o bang khac
--      KHONG the gay ORA-54031 cho bang nay. Khong can mo rong pham vi.
--
-- BAI HOC 2026-07-28 - DOC KY:
--   Buoc ADD LAI da bi BO QUA vi no nam duoi dang COMMENT giua mot khoi dan
--   nhan "chay tuan tu". Ket qua: 2 cot tien bi drop va khong add lai, 20 view
--   + V_HIS_TREATMENT_FEE* + PRO_CALC/PRO_CALC_2 INVALID va KHONG revalidate
--   duoc (ORA-00904: invalid identifier). V_HIS_SERE_SERV la view loi nen app
--   dung. Vi vay: buoc ADD LAI phai la MOT FILE CO SO RIENG, khong bao gio la
--   comment. Tool release ap het moi file nen khong bo qua duoc.
-- =============================================================================
