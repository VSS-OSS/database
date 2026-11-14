BEGIN
  NULL;   -- 17.sql tam bo qua
END;

-- =============================================================================
-- 25.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 9
-- Ngay   : 2026-07-28
--
-- MUC DICH: schema nao THAT SU dang cai tren instance nay.
--
-- Repo co folder cho khoang 80 schema (ACS_RS, AGM_RS, ... YTT_RS) nhung mot
-- instance thuc te chi cai mot phan. Dung mat thoi gian lam migration cho schema
-- khong ton tai, va dung tuong la da lam het khi thuc ra schema do khong co.
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
--
-- CACH DUNG: doi chieu ket qua nay voi ket qua 12.sql.
--   - Schema co trong 12.sql  -> co cot so the, phai xu ly.
--   - Schema co o day nhung khong co trong 12.sql -> khong co cot so the, bo qua.
--   - Schema co trong ke hoach nhung KHONG co o day -> khong cai tren instance
--     nay, bo khoi ke hoach cho instance nay (nhung van co the can cho instance
--     khac - moi benh vien cai khac nhau).
--
-- DA BIET (tu ra soat repo, CHUA doi chieu voi instance nao):
--   Co the lien quan : MCH_RS, MPI_RS, HID_RS, COS_RS, LOC_RS, DKK_RS, TYT_RS,
--                      DMS_RS, CDK_RS
--   Da >= 17, bo qua : EMR_RS(20), LIS_RS(20), HXT_RS(20), VNT_RS(20), HAS_RS(20)
--   Khong co cot the : HSK_RS, VSK_RS, EHR_RS
--   Nghi da retire   : CDK_RS - khong co BackEnd\CDK, khong co RELEASE\CDK, va
--                      file DDL gan nhu trung khop DKK_RS (cung CARD_CODE
--                      VARCHAR2(16), cung virtual column VIR_PEOPLE_NAME, cung
--                      cach danh so CHK1-CHK4) -> trong nhu ban tien nhiem.
--                      File nay xac nhan giup: neu CDK_RS khong co trong ket qua
--                      thi bo han khoi ke hoach.
-- =============================================================================

--SET PAGESIZE 200
--SET LINESIZE 300

--SELECT u.username AS schema_owner,
 --      (SELECT COUNT(*) FROM dba_tables t WHERE t.owner = u.username) AS so_bang,
 --      u.account_status,
 --      u.created
--FROM   dba_users u
--WHERE  u.username LIKE '%\_RS' ESCAPE '\'
--ORDER  BY u.username;

-- =============================================================================
-- SAU KHI CHAY: chot danh sach schema thuc te phai xu ly cho instance NAY.
-- Ghi ro ten instance vao ket qua khi luu - moi benh vien cai khac nhau, danh
-- sach cua instance nay khong dung cho instance khac.
--
-- HET PHAN PHAT HIEN (12.sql -> 25.sql).
-- Gui output 12, 14, 15, 17, 18, 20 truoc - do la 6 file quyet dinh cac buoc sua
-- phai lam gi. Cac file con lai la bo tro.
-- =============================================================================
