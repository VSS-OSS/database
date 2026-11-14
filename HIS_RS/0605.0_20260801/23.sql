BEGIN
  NULL;   -- 17.sql tam bo qua
END;

-- =============================================================================
-- 23.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN + KIEM TRA SAU  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 7
-- Ngay   : 2026-07-28
--
-- MUC DICH: VIEW dang phoi so the ma con hep hon 17.
--
-- File nay chay HAI LAN:
--   - Truoc khi sua: de biet co bao nhieu view lien quan.
--   - SAU khi sua va SAU khi recompile: luc do PHAI TRA VE 0 DONG. Con dong nao
--     la view do chua duoc bien dich lai.
--
-- VI SAO VIEW CAN RECOMPILE: view chi cap nhat metadata do dai cot cua CHINH NO
-- khi duoc BIEN DICH LAI. Cot goc len 17 nhung view chua compile thi client doc
-- qua view van thay 15 va co the bi cat. Day la loai loi im lang.
--
-- DOC KET QUA - hai truong hop khac nhau:
--   data_length < 17 va > 0  -> view chua duoc compile lai. Compile no.
--   data_length = 0          -> view dang INVALID, Oracle khong bao duoc metadata
--                               thuc. Day KHONG phai "cot hep" - day la view
--                               khong compile duoc. Phai xem all_errors de biet
--                               vi sao. Ngay 2026-07-28 dung tinh huong nay:
--                               20 view HIS_RS bao data_length = 0 vi thieu cot
--                               ao VIR_TOTAL_PATIENT_PRICE_BHYT chua add lai.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
--
-- KHONG LOC THEO TIEN TO TEN VIEW - day la loi tung mac phai:
--   HIS_RS co BA HO view: V_HIS_*, D_HIS_* (D_HIS_CARD_PATIENT, D_HIS_PATIENT,
--   D_HIS_PATIENT_CARD...) va L_HIS_* (L_HIS_SERVICE_REQ, L_HIS_TREATMENT_2...).
--   Loc 'V_%' bo sot sach ca nhom D_ va L_. Vi vay file nay JOIN DBA_VIEWS de
--   chac chan lay dung view, moi ho ten.
-- =============================================================================

--SET PAGESIZE 200
--SET LINESIZE 300

--SELECT tc.owner, tc.table_name AS view_name, tc.column_name,
--       tc.data_length, tc.char_used,
--       CASE WHEN tc.data_length = 0 THEN '>>> VIEW DANG INVALID - xem all_errors'
--            ELSE '>>> CHUA COMPILE LAI'
--       END AS ket_luan
--FROM   dba_tab_columns tc
--       JOIN dba_views v
--         ON  v.owner = tc.owner
--         AND v.view_name = tc.table_name
--WHERE  (   tc.column_name LIKE '%HEIN_CARD%'
--        OR tc.column_name LIKE '%BHYT_NUMBER%')
--AND    tc.data_type LIKE 'VARCHAR2%'
--AND    tc.data_length < 17
--AND    tc.owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS','OLAPSYS','WMSYS')
--ORDER  BY tc.owner, tc.table_name, tc.column_name;

-- =============================================================================
-- KEM THEO: neu co dong data_length = 0, chay tiep cai nay de biet loi that.
-- =============================================================================
--SELECT owner, name, type, line, position, text
--FROM   dba_errors
--WHERE  owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS','OLAPSYS','WMSYS')
--AND    type = 'VIEW'
--ORDER  BY owner, name, sequence;

-- =============================================================================
-- SAU KHI CHAY (lan cuoi, sau recompile): PHAI 0 dong o query dau.
-- Con dong nao thi CHUA DUOC MO TRAFFIC.
-- =============================================================================
