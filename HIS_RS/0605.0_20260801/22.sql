BEGIN
  NULL;   -- 17.sql tam bo qua
END;
-- =============================================================================
-- 22.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 6
-- Ngay   : 2026-07-28
--
-- MUC DICH: PL/SQL khai CUNG VARCHAR2(15) cho so the.
--
-- Recompile KHONG CHUA DUOC loi nay. Phan biet 2 kieu khai:
--     v_the HIS_SERE_SERV.HEIN_CARD_NUMBER%TYPE;   -> tu len 17 sau recompile
--     v_the VARCHAR2(15);                          -> van 15 mai mai
-- Kieu thu hai bien dich SACH, khong loi gi, roi den RUNTIME moi nem
--     ORA-06502: PL/SQL: numeric or value error: character string buffer too small
-- khi mot the 17 ky tu chay qua. Tuc no xuat hien SAU KHI DA MO TRAFFIC, khi da
-- co benh nhan that. Vi vay phai ra soat TRUOC.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
--
-- KY VONG: tren HIS_RS ket qua la 0 dong khai cung (da kiem 2026-07-28: chi co
--          dinh nghia object type T_HIS_SERE_SERV, va cai do da xu ly).
--          Cac schema khac PHAI kiem rieng.
--
-- LUU Y VE FALSE POSITIVE: file nay co tim ca SUBSTR va LENGTH, nen se tra ve
-- ca nhung dong dung 2 ham do mot cach binh thuong. Doc tung dong, phan loai:
--   - VARCHAR2(1x) khai cho bien so the        -> PHAI SUA
--   - SUBSTR tren so the theo VI TRI CO DINH   -> PHAI XEM LAI (bay layout)
--   - LENGTH(so the) = 15 lam dieu kien        -> PHAI SUA
--   - con lai                                  -> bo qua, ghi ly do
--
-- CAN LUU Y: DBA_SOURCE khong chua than TRIGGER day du trong moi phien ban.
-- File nay quet PACKAGE / PROCEDURE / FUNCTION / TYPE. Trigger da co 21.sql.
-- =============================================================================

--SET PAGESIZE 200
--SET LINESIZE 300

--SELECT owner, name, type, line, TRIM(text) AS source_line
--FROM   dba_source
--WHERE  owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS','OLAPSYS','WMSYS')
--AND    (   UPPER(text) LIKE '%HEIN_CARD%'
--        OR UPPER(text) LIKE '%BHYT_NUMBER%')
--AND    (   REGEXP_LIKE(UPPER(text), 'VARCHAR2\s*\(\s*1[0-6]\s*(BYTE|CHAR)?\s*\)')
--        OR REGEXP_LIKE(UPPER(text), 'SUBSTR\s*\(')
--        OR REGEXP_LIKE(UPPER(text), 'LENGTHB?\s*\('))
--ORDER  BY owner, name, type, line;

-- =============================================================================
-- SAU KHI CHAY: moi dong PHAI SUA la mot viec sua PL/SQL tay, KHONG phai DDL.
-- Chung khong chan buoc noi cot, nhung phai xong TRUOC khi cho the 17 ky tu di
-- vao he thong - neu khong thi loi se hien ra o tay benh nhan chu khong o cua so
-- bao tri.
--
-- CACH SUA khuyen nghi: doi sang %TYPE thay vi khai cung. Nhu vay lan sau doi
-- do rong cot la tu dong theo, khong phai ra soat lai.
-- =============================================================================
