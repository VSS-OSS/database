BEGIN
  NULL;   -- 17.sql tam bo qua
END;

-- =============================================================================
-- 19.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 3E
-- Ngay   : 2026-07-28
--
-- MUC DICH: *** COT AO CO KHAI DATATYPE TUONG MINH KHONG? ***
--
-- 15.sql cho BIEU THUC cua cot ao, nhung KHONG cho biet cot ao co khai datatype
-- tuong minh hay de Oracle tu suy. Hai truong hop khac nhau:
--     VIR_XXX AS (bieu thuc)                  -> Oracle tu suy kieu
--     VIR_XXX NUMBER(19,4) AS (bieu thuc)     -> khai tuong minh
--
-- Neu DDL that la truong hop thu hai ma lenh ADD khi dung lai BO MAT
-- NUMBER(19,4), Oracle se tu suy kieu va co the ra scale khac -> LECH TIEN AM
-- THAM. Voi cot tien thi day la che do loi khong the chap nhan.
--
-- DBA_TAB_COLS.DATA_DEFAULT khong chua thong tin nay. Chi GET_DDL co.
-- GET_DDL tra CLOB nen KHONG bi cat.
--
-- CHI DOC - khong sua gi.
--
-- FILE NAY LA TEMPLATE - PHAI DIEN TEN BANG. Day la mot trong hai cho bat buoc
-- hai luot (cai kia la 20.sql phan 4B), vi ten bang phai lay tu ket qua 15.sql.
--
-- QUYEN: can SELECT_CATALOG_ROLE neu khong chay bang chinh owner cua bang.
--
-- CACH DUNG:
--   1. Lay danh sach bang tu ket qua 15.sql (cot dau moi dong: OWNER.BANG.COT).
--   2. Bo comment dong duoi, dien TEN_BANG va OWNER, chay cho TUNG bang.
--   3. LUU KET QUA RA FILE.
--   4. Tim tung dong VIR_* trong DDL do. Neu no co dang
--          "VIR_XXX" NUMBER(19,4) GENERATED ALWAYS AS (...) VIRTUAL
--      thi lenh ADD khi dung lai PHAI mang theo NUMBER(19,4).
-- =============================================================================

--SET LONG 2000000
--SET LONGCHUNKSIZE 200000
--SET PAGESIZE 0
--SET LINESIZE 32767

-- Dien ten bang va owner roi bo comment:
--
-- SELECT DBMS_METADATA.GET_DDL('TABLE','<TEN_BANG>','<OWNER>') FROM dual;
--
-- Vi du:
-- SELECT DBMS_METADATA.GET_DDL('TABLE','HIS_SERE_SERV','HIS_RS') FROM dual;
-- SELECT DBMS_METADATA.GET_DDL('TABLE','MPI_ACCOUNT','MPI_RS')  FROM dual;

-- =============================================================================
-- GHI CHU VE HIS_RS (da xu ly 2026-07-28):
--   Lan do KHONG chay GET_DDL truoc khi drop. Lenh ADD dung lai khong mang
--   datatype, va SUM() truoc/sau TRUNG KHIT nen suy ra 2 cot ao khong khai
--   tuong minh.
--   NHUNG do la SUY RA TU KET QUA, khong phai kiem truc tiep. Ket qua dung
--   nhung cach lam thieu mot buoc.
--   => Cac schema con lai PHAI kiem truc tiep bang GET_DDL truoc khi drop.
--      Dung lap lai cach lam thieu buoc chi vi lan truoc may man dung.
-- =============================================================================
