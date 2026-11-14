BEGIN
  NULL;   -- 17.sql tam bo qua
END;

-- =============================================================================
-- 17.sql  -  SO THE BHYT 15 -> 17  |  PHAT HIEN  |  CHI DOC
-- Nguon  : tach tu 00_DISCOVERY_ALL_SCHEMAS.sql, MUC 3C
-- Ngay   : 2026-07-28
--
-- MUC DICH: STATISTICS EXTENSION dung cot ao -> lam CHINH LENH DROP nem ORA-54031.
--
-- Day la VONG THU HAI cua cung mot bay: ban da biet phai drop cot ao truoc khi
-- MODIFY, nhung ban thân lenh DROP cot ao cung co the bi chan - boi mot
-- statistics extension (column group) dung cot ao do.
--
-- NEU CO DONG NAO:
--   PHAI dung DBMS_STATS.DROP_EXTENDED_STATS, KHONG dung ALTER TABLE.
--   Ghi lai noi dung cot EXTENSION de CREATE_EXTENDED_STATS lai sau.
--   Vi du:
--     BEGIN DBMS_STATS.DROP_EXTENDED_STATS('<OWNER>','<BANG>','(<EXTENSION>)'); END;
--     /
--     ... drop cot ao, MODIFY cot that, add lai cot ao ...
--     BEGIN DBMS_STATS.CREATE_EXTENDED_STATS('<OWNER>','<BANG>','(<EXTENSION>)'); END;
--     /
--
-- CHI DOC - khong sua gi. Chay lai bao nhieu lan cung duoc.
--
-- LUU Y KIEU DU LIEU: DBA_STAT_EXTENSIONS.EXTENSION la CLOB, KHAC ba cot LONG
-- o cac file 14/15/20. CLOB thi LIKE duoc binh thuong trong SQL, nen file nay
-- la SQL thuan chu khong phai PL/SQL. Dung "sua cho nhat quan" voi 14/15.
--
-- KY VONG: 0 dong.
--   Tren HIS_SERE_SERV da doi chieu toan bo cac cot SYS_STS...$ (statistics
--   extension dang SYS_OP_COMBINED_HASH): KHONG cai nao chua HEIN_CARD_NUMBER,
--   nen HIS_RS khong bi. Cac schema khac phai kiem rieng.
-- =============================================================================

--SET PAGESIZE 200
--SET LINESIZE 300

--SELECT owner, table_name, extension_name, extension, creator
--FROM   dba_stat_extensions
--WHERE  owner NOT IN ('SYS','SYSTEM','XDB','MDSYS','CTXSYS','OLAPSYS','WMSYS')
--AND    (   UPPER(extension) LIKE '%HEIN_CARD%'
  --      OR UPPER(extension) LIKE '%BHYT_NUMBER%'
    --    OR UPPER(extension) LIKE '%VIR_%PRICE%')
--ORDER  BY owner, table_name, extension_name;

-- =============================================================================
-- SAU KHI CHAY: 0 dong -> di tiep 18.sql.
--               Co dong -> ghi lai EXTENSION, them buoc DROP_EXTENDED_STATS vao
--               ke hoach TRUOC buoc drop cot ao, va buoc CREATE_EXTENDED_STATS
--               SAU buoc add lai cot ao.
-- =============================================================================
