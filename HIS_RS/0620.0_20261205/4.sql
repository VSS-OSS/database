-- Toi uu cau kiem xung dot thoi gian may (HisSereServExtCheckConflict.LoadAllExtsForMachines):
--   ... AND ((MACHINE_ID IN (...)) OR (MACHINE_IDS IS NOT NULL AND INSTR(... MACHINE_IDS ...) > 0))
--   AND BEGIN_TIME < :max_end AND END_TIME > :min_begin
-- Dieu kien INSTR tren MACHINE_IDS khong dung duoc index B-tree (INDEX10), va OR giua 2 nhanh
-- khien Oracle full scan bang. Vi END_TIME > :min_begin la dieu kien chon loc nhat (chi cac ban ghi
-- ket thuc sau thoi diem dang xet), dat END_TIME dung dau va kem cac cot loc con lai de toan bo
-- WHERE duoc danh gia ngay tren index, chi truy cap bang theo ROWID cho ban ghi khop.
CREATE INDEX HIS_SERE_SERV_EXT_INDEX11 ON HIS_SERE_SERV_EXT (END_TIME, BEGIN_TIME, MACHINE_ID, IS_ACTIVE, IS_DELETE, MACHINE_IDS) ONLINE;
