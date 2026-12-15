-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/4.sql (r13191, dieplv1, Dec 05)
-- Viet lai: chi tao khi chua co index cung ten hoac cung danh sach cot; ban Standard Edition (ORA-00439) thi tao khong ONLINE.
-- Toi uu cau kiem xung dot thoi gian may (HisSereServExtCheckConflict.LoadAllExtsForMachines):
--   ... AND ((MACHINE_ID IN (...)) OR (MACHINE_IDS IS NOT NULL AND INSTR(... MACHINE_IDS ...) > 0))
--   AND BEGIN_TIME < :max_end AND END_TIME > :min_begin
-- Dieu kien INSTR tren MACHINE_IDS khong dung duoc index B-tree (INDEX10), va OR giua 2 nhanh
-- khien Oracle full scan bang. Vi END_TIME > :min_begin la dieu kien chon loc nhat (chi cac ban ghi
-- ket thuc sau thoi diem dang xet), dat END_TIME dung dau va kem cac cot loc con lai de toan bo
-- WHERE duoc danh gia ngay tren index, chi truy cap bang theo ROWID cho ban ghi khop.
DECLARE
  e_no_online EXCEPTION;
  PRAGMA EXCEPTION_INIT(e_no_online, -439);
  PROCEDURE TAO_INDEX(p_name VARCHAR2, p_table VARCHAR2, p_cols VARCHAR2, p_opt VARCHAR2) IS
    v_n NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_n FROM USER_OBJECTS WHERE OBJECT_NAME = p_name;
    IF v_n > 0 THEN
      RETURN;
    END IF;
    SELECT COUNT(*) INTO v_n
      FROM (SELECT LISTAGG(COLUMN_NAME, ',') WITHIN GROUP (ORDER BY COLUMN_POSITION) AS COLS
              FROM USER_IND_COLUMNS WHERE TABLE_NAME = p_table GROUP BY INDEX_NAME)
     WHERE COLS = REPLACE(p_cols, ' ', '');
    IF v_n > 0 THEN
      RETURN;
    END IF;
    BEGIN
      EXECUTE IMMEDIATE 'CREATE INDEX ' || p_name || ' ON ' || p_table || ' (' || p_cols || ') ' || p_opt || ' ONLINE';
    EXCEPTION
      WHEN e_no_online THEN
        EXECUTE IMMEDIATE 'CREATE INDEX ' || p_name || ' ON ' || p_table || ' (' || p_cols || ') ' || p_opt;
    END;
    IF INSTR(UPPER(p_opt), 'PARALLEL') > 0 THEN
      EXECUTE IMMEDIATE 'ALTER INDEX ' || p_name || ' NOPARALLEL';
    END IF;
  END;
BEGIN
  TAO_INDEX('HIS_SERE_SERV_EXT_INDEX11', 'HIS_SERE_SERV_EXT', 'END_TIME, BEGIN_TIME, MACHINE_ID, IS_ACTIVE, IS_DELETE, MACHINE_IDS', NULL);
END;
/
