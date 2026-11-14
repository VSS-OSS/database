-- ============================================================================
-- MIGRATION SCRIPT: VE COMBO DA DIA DIEM
-- Database: Oracle (Schema: VTQ_RS)
-- Version: 1.0
-- Date: 2026-04-16
-- Description: Bo sung tinh nang ve combo nhieu dia diem cho to chuc
-- ============================================================================
-- HUONG DAN SU DUNG:
--   1. Ket noi vao schema VTQ_RS
--   2. Chay tung SECTION theo thu tu (1 -> 5)
--   3. Chay SECTION 6 (VERIFY) de kiem tra ket qua
--   4. Chay SECTION 7 (DU LIEU MAU) tren moi truong TEST neu can
--   5. Neu can rollback, chay SECTION ROLLBACK o cuoi file
--   6. Sau khi chay xong, cap nhat EDMX model trong Visual Studio:
--      - Mo DataModel.edmx > Update Model from Database
--      - Them bang VTQ_COMBO_CONFIG
--      - Cap nhat cac bang: VTQ_VISIT_PLACE, VTQ_GROUP_TICKET,
--        VTQ_GROUP_TICKET_PLACE, VTQ_TICKET
-- ============================================================================


-- ============================================================================
-- SECTION 1: TAO BANG VTQ_COMBO_CONFIG
-- Cau hinh combo theo to chuc: combo level, gia, mau hoa don
-- ============================================================================

CREATE TABLE VTQ_COMBO_CONFIG (
    -- === Cot chuan (giong cac bang khac trong he thong) ===
    ID                      NUMBER(19)       NOT NULL,
    CREATE_TIME             NUMBER(14),
    MODIFY_TIME             NUMBER(14),
    CREATOR                 VARCHAR2(50),
    MODIFIER                VARCHAR2(50),
    APP_CREATOR             VARCHAR2(50),
    APP_MODIFIER            VARCHAR2(50),
    IS_ACTIVE               NUMBER(2)        DEFAULT 1,
    IS_DELETE               NUMBER(2)        DEFAULT 0,
    GROUP_CODE              VARCHAR2(50),

    -- === Cot nghiep vu ===

    -- Ma to chuc (nhom cac dia diem, map voi VTQ_VISIT_PLACE.ORG_CODE)
    ORG_CODE                VARCHAR2(50)     NOT NULL,

    -- Cap combo: 3, 4, 5, 6 (so dia diem trong combo)
    COMBO_LEVEL             NUMBER(2)        NOT NULL,

    -- Ten hien thi: "Combo 3 diem", "Combo 4 diem"...
    COMBO_NAME              VARCHAR2(200),

    -- Gia ve thuong (number(19,4) theo chuan PRICE cua he thong)
    PRICE                   NUMBER(19, 4)    DEFAULT 0,

    -- Gia ve uu tien
    PRIORITY_PRICE          NUMBER(19, 4)    DEFAULT 0,

    -- Mau so va ky hieu hoa don dien tu (giong E_PATTERN, E_SERIAL trong VTQ_TICKET_BOOK)
    E_PATTERN               VARCHAR2(50),
    E_SERIAL                VARCHAR2(50),

    -- Thu tu hien thi tren app
    SORT_ORDER              NUMBER(4)        DEFAULT 0,

    CONSTRAINT VTQ_COMBO_CONFIG_PK PRIMARY KEY (ID)
);

-- Sequence cho auto-increment ID
CREATE SEQUENCE VTQ_COMBO_CONFIG_SEQ
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Trigger auto-increment (tuong thich Oracle 11g+)
CREATE OR REPLACE TRIGGER VTQ_COMBO_CONFIG_TRG
    BEFORE INSERT ON VTQ_COMBO_CONFIG
    FOR EACH ROW
BEGIN
    IF :NEW.ID IS NULL THEN
        SELECT VTQ_COMBO_CONFIG_SEQ.NEXTVAL INTO :NEW.ID FROM DUAL;
    END IF;
END;
/

-- Index: tim combo config theo org_code (truy van thuong xuyen tu app)
CREATE INDEX VTQ_COMBO_CONFIG_IDX1
    ON VTQ_COMBO_CONFIG (ORG_CODE, IS_ACTIVE, IS_DELETE);

-- Unique: moi to chuc chi co 1 config active cho moi combo level
-- Dung function-based index vi Oracle khong ho tro partial index (WHERE clause)
-- Khi IS_DELETE = 1, CASE tra ve NULL => Oracle khong index NULL => bo qua record da xoa
CREATE UNIQUE INDEX VTQ_COMBO_CONFIG_UQ1
    ON VTQ_COMBO_CONFIG (
        CASE WHEN NVL(IS_DELETE, 0) = 0 THEN ORG_CODE ELSE NULL END,
        CASE WHEN NVL(IS_DELETE, 0) = 0 THEN COMBO_LEVEL ELSE NULL END
    );

COMMENT ON TABLE  VTQ_COMBO_CONFIG               IS 'Cau hinh ve combo da dia diem theo to chuc';
COMMENT ON COLUMN VTQ_COMBO_CONFIG.ORG_CODE       IS 'Ma to chuc (nhom dia diem), map voi VTQ_VISIT_PLACE.ORG_CODE';
COMMENT ON COLUMN VTQ_COMBO_CONFIG.COMBO_LEVEL    IS 'So dia diem trong combo: 3, 4, 5, 6';
COMMENT ON COLUMN VTQ_COMBO_CONFIG.PRICE          IS 'Gia ve combo - doi tuong thuong';
COMMENT ON COLUMN VTQ_COMBO_CONFIG.PRIORITY_PRICE IS 'Gia ve combo - doi tuong uu tien';
COMMENT ON COLUMN VTQ_COMBO_CONFIG.E_PATTERN      IS 'Mau so hoa don dien tu cho ve combo';
COMMENT ON COLUMN VTQ_COMBO_CONFIG.E_SERIAL       IS 'Ky hieu hoa don dien tu cho ve combo';
COMMENT ON COLUMN VTQ_COMBO_CONFIG.SORT_ORDER     IS 'Thu tu hien thi tren app/web';


-- ============================================================================
-- SECTION 2: ALTER TABLE VTQ_VISIT_PLACE
-- Them cot ORG_CODE, ORG_NAME, IS_COMBO_ENABLED
-- Muc dich: nhom cac dia diem thanh to chuc de ban ve combo
-- ============================================================================

ALTER TABLE VTQ_VISIT_PLACE ADD (
    -- Ma to chuc: nhom cac dia diem thuoc cung 1 to chuc
    -- VD: "BQL_HOAN_KIEM" cho 6 dia diem cua BQL Ho Hoan Kiem va Pho co
    ORG_CODE                VARCHAR2(50),

    -- Ten to chuc (hien thi tren app)
    ORG_NAME                VARCHAR2(500),

    -- 1 = to chuc co bat ve combo, 0 = khong
    -- App kiem tra field nay de hien thi tab "Ve combo"
    IS_COMBO_ENABLED        NUMBER(2)        DEFAULT 0
);

CREATE INDEX VTQ_VISIT_PLACE_IDX_ORG
    ON VTQ_VISIT_PLACE (ORG_CODE);

COMMENT ON COLUMN VTQ_VISIT_PLACE.ORG_CODE          IS 'Ma to chuc nhom dia diem. Cac place cung ORG_CODE duoc chon khi ban ve combo';
COMMENT ON COLUMN VTQ_VISIT_PLACE.ORG_NAME           IS 'Ten to chuc hien thi tren app';
COMMENT ON COLUMN VTQ_VISIT_PLACE.IS_COMBO_ENABLED   IS '1 = bat tinh nang ve combo, 0 = khong. App dung de hien/an tab Ve combo';


-- ============================================================================
-- SECTION 3: ALTER TABLE VTQ_GROUP_TICKET
-- Them cot IS_COMBO, COMBO_CONFIG_ID, COMBO_LEVEL, COMBO_OBJECT_TYPE
-- Muc dich: phan biet ve group cu (BTLS) va ve combo moi
-- ============================================================================

ALTER TABLE VTQ_GROUP_TICKET ADD (
    -- 0 hoac NULL = ve group cu (BTLS CS1/CS2), 1 = ve combo da dia diem moi
    IS_COMBO                NUMBER(2)        DEFAULT 0,

    -- FK toi VTQ_COMBO_CONFIG.ID (NULL neu la ve group cu)
    COMBO_CONFIG_ID         NUMBER(19),

    -- Denormalized tu VTQ_COMBO_CONFIG.COMBO_LEVEL (3,4,5,6)
    -- Luu truc tiep de truy van nhanh, khong can JOIN
    COMBO_LEVEL             NUMBER(2),

    -- Doi tuong ve: 1 = thuong (VTQ_TICKET_TYPE.ID__THUONG),
    --               2 = uu tien (VTQ_TICKET_TYPE.ID__UU_TIEN)
    COMBO_OBJECT_TYPE       NUMBER(2)        DEFAULT 1
);

ALTER TABLE VTQ_GROUP_TICKET
    ADD CONSTRAINT VTQ_GROUP_TICKET_FK_CC
    FOREIGN KEY (COMBO_CONFIG_ID) REFERENCES VTQ_COMBO_CONFIG (ID);

CREATE INDEX VTQ_GROUP_TICKET_IDX_COMBO
    ON VTQ_GROUP_TICKET (IS_COMBO, COMBO_CONFIG_ID);

COMMENT ON COLUMN VTQ_GROUP_TICKET.IS_COMBO          IS '0 = ve group cu (BTLS), 1 = ve combo da dia diem';
COMMENT ON COLUMN VTQ_GROUP_TICKET.COMBO_CONFIG_ID    IS 'FK den VTQ_COMBO_CONFIG.ID. NULL = ve group cu';
COMMENT ON COLUMN VTQ_GROUP_TICKET.COMBO_LEVEL        IS 'Denormalized: so dia diem combo (3,4,5,6). NULL = ve group cu';
COMMENT ON COLUMN VTQ_GROUP_TICKET.COMBO_OBJECT_TYPE  IS '1 = ve thuong, 2 = ve uu tien. Chi ap dung khi IS_COMBO = 1';


-- ============================================================================
-- SECTION 4: ALTER TABLE VTQ_GROUP_TICKET_PLACE
-- Them cot IS_SELECTED, USE_TIME, SURVEYOR_LOGINNAME, SURVEYOR_USERNAME
-- Muc dich: track trang thai su dung ve combo tung dia diem
-- ============================================================================

ALTER TABLE VTQ_GROUP_TICKET_PLACE ADD (
    -- 1 = dia diem duoc NV ban ve chon trong combo
    -- 0 = khong (mac dinh, tuong thich ve group cu)
    IS_SELECTED             NUMBER(2)        DEFAULT 0,

    -- Thoi diem su dung ve tai dia diem nay (number(14) theo chuan he thong)
    -- NULL = chua su dung tai diem nay
    USE_TIME                NUMBER(14),

    -- Thong tin nguoi kiem ve tai dia diem (giong VTQ_TICKET_PLACE)
    SURVEYOR_LOGINNAME      VARCHAR2(50),
    SURVEYOR_USERNAME       VARCHAR2(100)
);

CREATE INDEX VTQ_GTP_IDX_COMBO
    ON VTQ_GROUP_TICKET_PLACE (TDL_GROUP_TICKET_CODE, IS_SELECTED);

COMMENT ON COLUMN VTQ_GROUP_TICKET_PLACE.IS_SELECTED        IS '1 = dia diem duoc chon trong combo, 0 = khong';
COMMENT ON COLUMN VTQ_GROUP_TICKET_PLACE.USE_TIME            IS 'Thoi diem su dung ve tai dia diem. NULL = chua dung';
COMMENT ON COLUMN VTQ_GROUP_TICKET_PLACE.SURVEYOR_LOGINNAME  IS 'Login nguoi kiem ve danh dau su dung tai dia diem';
COMMENT ON COLUMN VTQ_GROUP_TICKET_PLACE.SURVEYOR_USERNAME   IS 'Ten nguoi kiem ve danh dau su dung tai dia diem';


-- ============================================================================
-- SECTION 5: ALTER TABLE VTQ_TICKET
-- Them cot IS_COMBO, COMBO_LEVEL
-- Muc dich: danh dau nhanh ve combo cho thong ke, bao cao, loc
-- ============================================================================

ALTER TABLE VTQ_TICKET ADD (
    -- 0 hoac NULL = ve thuong/ve group cu, 1 = ve combo da dia diem
    IS_COMBO                NUMBER(2)        DEFAULT 0,

    -- Denormalized: so dia diem combo (3,4,5,6). NULL = khong phai combo
    COMBO_LEVEL             NUMBER(2)
);

CREATE INDEX VTQ_TICKET_IDX_COMBO
    ON VTQ_TICKET (IS_COMBO, COMBO_LEVEL);

COMMENT ON COLUMN VTQ_TICKET.IS_COMBO    IS '0 = ve thuong/group cu, 1 = ve combo da dia diem';
COMMENT ON COLUMN VTQ_TICKET.COMBO_LEVEL IS 'So dia diem combo (3,4,5,6). NULL = khong phai combo';


-- ============================================================================
-- SECTION 6: VERIFY - KIEM TRA KET QUA SAU KHI CHAY MIGRATION
-- Chay cac cau SELECT ben duoi de xac nhan migration thanh cong
-- ============================================================================

-- 6.1 Kiem tra bang VTQ_COMBO_CONFIG da tao
SELECT table_name, num_rows
FROM user_tables
WHERE table_name = 'VTQ_COMBO_CONFIG';

-- 6.2 Kiem tra cot moi tren VTQ_VISIT_PLACE
SELECT column_name, data_type, data_length, data_precision, data_scale, nullable
FROM user_tab_columns
WHERE table_name = 'VTQ_VISIT_PLACE'
  AND column_name IN ('ORG_CODE', 'ORG_NAME', 'IS_COMBO_ENABLED')
ORDER BY column_id;

-- 6.3 Kiem tra cot moi tren VTQ_GROUP_TICKET
SELECT column_name, data_type, data_length, data_precision, data_scale, nullable
FROM user_tab_columns
WHERE table_name = 'VTQ_GROUP_TICKET'
  AND column_name IN ('IS_COMBO', 'COMBO_CONFIG_ID', 'COMBO_LEVEL', 'COMBO_OBJECT_TYPE')
ORDER BY column_id;

-- 6.4 Kiem tra cot moi tren VTQ_GROUP_TICKET_PLACE
SELECT column_name, data_type, data_length, data_precision, data_scale, nullable
FROM user_tab_columns
WHERE table_name = 'VTQ_GROUP_TICKET_PLACE'
  AND column_name IN ('IS_SELECTED', 'USE_TIME', 'SURVEYOR_LOGINNAME', 'SURVEYOR_USERNAME')
ORDER BY column_id;

-- 6.5 Kiem tra cot moi tren VTQ_TICKET
SELECT column_name, data_type, data_length, data_precision, data_scale, nullable
FROM user_tab_columns
WHERE table_name = 'VTQ_TICKET'
  AND column_name IN ('IS_COMBO', 'COMBO_LEVEL')
ORDER BY column_id;

-- 6.6 Kiem tra FK constraint
SELECT constraint_name, table_name, r_constraint_name
FROM user_constraints
WHERE constraint_name = 'VTQ_GROUP_TICKET_FK_CC';

-- 6.7 Kiem tra indexes
SELECT index_name, table_name, uniqueness
FROM user_indexes
WHERE index_name IN (
    'VTQ_COMBO_CONFIG_IDX1',
    'VTQ_COMBO_CONFIG_UQ1',
    'VTQ_VISIT_PLACE_IDX_ORG',
    'VTQ_GROUP_TICKET_IDX_COMBO',
    'VTQ_GTP_IDX_COMBO',
    'VTQ_TICKET_IDX_COMBO'
);

-- 6.8 Kiem tra sequence
SELECT sequence_name, last_number
FROM user_sequences
WHERE sequence_name = 'VTQ_COMBO_CONFIG_SEQ';

-- 6.9 Kiem tra trigger
SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name = 'VTQ_COMBO_CONFIG_TRG';

-- 6.10 Kiem tra du lieu cu khong bi anh huong
-- Tat ca GROUP_TICKET cu phai co IS_COMBO = 0 (default)
SELECT COUNT(*) AS TOTAL_GROUP_TICKETS,
       SUM(CASE WHEN IS_COMBO = 0 OR IS_COMBO IS NULL THEN 1 ELSE 0 END) AS OLD_GROUP_TICKETS,
       SUM(CASE WHEN IS_COMBO = 1 THEN 1 ELSE 0 END) AS NEW_COMBO_TICKETS
FROM VTQ_GROUP_TICKET;

-- Tat ca TICKET cu phai co IS_COMBO = 0 (default)
SELECT COUNT(*) AS TOTAL_TICKETS,
       SUM(CASE WHEN IS_COMBO = 0 OR IS_COMBO IS NULL THEN 1 ELSE 0 END) AS OLD_TICKETS,
       SUM(CASE WHEN IS_COMBO = 1 THEN 1 ELSE 0 END) AS NEW_COMBO_TICKETS
FROM VTQ_TICKET;


-- ============================================================================
-- SECTION 7: DU LIEU MAU - TO CHUC BQL HOAN KIEM VA PHO CO (6 dia diem)
-- ============================================================================
-- !! CHI CHAY TREN MOI TRUONG TEST / STAGING !!
-- !! CAN CAP NHAT PMS_PLACE_CODE CHO DUNG VOI DU LIEU THUC TE !!
-- ============================================================================

/*
-- -----------------------------------------------
-- Buoc 1: Cap nhat ORG_CODE cho cac dia diem thuoc to chuc
-- THAY DOI PMS_PLACE_CODE cho phu hop voi DB thuc te
-- -----------------------------------------------

UPDATE VTQ_VISIT_PLACE
SET ORG_CODE         = 'BQL_HOAN_KIEM',
    ORG_NAME         = 'BQL Ho Hoan Kiem va Pho co',
    IS_COMBO_ENABLED = 1,
    MODIFY_TIME      = TO_NUMBER(TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISS')),
    MODIFIER         = 'SYSTEM'
WHERE PMS_PLACE_CODE IN (
    'PLACE_001',   -- Den Ngoc Son           -> thay bang ma thuc te
    'PLACE_002',   -- Den Ba Kieu            -> thay bang ma thuc te
    'PLACE_003',   -- Thap But               -> thay bang ma thuc te
    'PLACE_004',   -- Nha Tuong niem         -> thay bang ma thuc te
    'PLACE_005',   -- Dinh Tran Ba           -> thay bang ma thuc te
    'PLACE_006'    -- Cau The Huc            -> thay bang ma thuc te
);

-- -----------------------------------------------
-- Buoc 2: Tao cau hinh combo cho to chuc
-- -----------------------------------------------

-- Combo 3 dia diem
INSERT INTO VTQ_COMBO_CONFIG (
    CREATE_TIME, CREATOR, IS_ACTIVE, IS_DELETE,
    ORG_CODE, COMBO_LEVEL, COMBO_NAME,
    PRICE, PRIORITY_PRICE,
    E_PATTERN, E_SERIAL, SORT_ORDER
) VALUES (
    TO_NUMBER(TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISS')),
    'SYSTEM', 1, 0,
    'BQL_HOAN_KIEM', 3, 'Combo 3 diem',
    150000, 100000,
    '1/001', 'AA/24E', 1
);

-- Combo 4 dia diem
INSERT INTO VTQ_COMBO_CONFIG (
    CREATE_TIME, CREATOR, IS_ACTIVE, IS_DELETE,
    ORG_CODE, COMBO_LEVEL, COMBO_NAME,
    PRICE, PRIORITY_PRICE,
    E_PATTERN, E_SERIAL, SORT_ORDER
) VALUES (
    TO_NUMBER(TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISS')),
    'SYSTEM', 1, 0,
    'BQL_HOAN_KIEM', 4, 'Combo 4 diem',
    180000, 120000,
    '1/001', 'AA/24E', 2
);

-- Combo 5 dia diem
INSERT INTO VTQ_COMBO_CONFIG (
    CREATE_TIME, CREATOR, IS_ACTIVE, IS_DELETE,
    ORG_CODE, COMBO_LEVEL, COMBO_NAME,
    PRICE, PRIORITY_PRICE,
    E_PATTERN, E_SERIAL, SORT_ORDER
) VALUES (
    TO_NUMBER(TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISS')),
    'SYSTEM', 1, 0,
    'BQL_HOAN_KIEM', 5, 'Combo 5 diem',
    200000, 140000,
    '1/001', 'AA/24E', 3
);

-- Combo 6 dia diem
INSERT INTO VTQ_COMBO_CONFIG (
    CREATE_TIME, CREATOR, IS_ACTIVE, IS_DELETE,
    ORG_CODE, COMBO_LEVEL, COMBO_NAME,
    PRICE, PRIORITY_PRICE,
    E_PATTERN, E_SERIAL, SORT_ORDER
) VALUES (
    TO_NUMBER(TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISS')),
    'SYSTEM', 1, 0,
    'BQL_HOAN_KIEM', 6, 'Combo 6 diem',
    250000, 170000,
    '1/001', 'AA/24E', 4
);

COMMIT;

-- Kiem tra du lieu mau
SELECT * FROM VTQ_COMBO_CONFIG WHERE ORG_CODE = 'BQL_HOAN_KIEM' ORDER BY COMBO_LEVEL;
SELECT PMS_PLACE_CODE, PMS_PLACE_NAME, ORG_CODE, IS_COMBO_ENABLED
FROM VTQ_VISIT_PLACE WHERE ORG_CODE = 'BQL_HOAN_KIEM';
*/


-- ============================================================================
-- SECTION ROLLBACK: PHUC HOI KHI CAN
-- ============================================================================
-- !! THAN TRONG: Script nay xoa toan bo cot/bang combo !!
-- !! Chi chay khi can huy toan bo thay doi !!
-- !! Luu y thu tu: xoa FK truoc, xoa bang sau !!
-- ============================================================================

/*
-- Buoc 1: Xoa du lieu mau (neu da insert)
DELETE FROM VTQ_COMBO_CONFIG WHERE ORG_CODE = 'BQL_HOAN_KIEM';
UPDATE VTQ_VISIT_PLACE SET ORG_CODE = NULL, ORG_NAME = NULL, IS_COMBO_ENABLED = 0
WHERE ORG_CODE = 'BQL_HOAN_KIEM';
COMMIT;

-- Buoc 2: Xoa index combo tren VTQ_TICKET
DROP INDEX VTQ_TICKET_IDX_COMBO;
ALTER TABLE VTQ_TICKET DROP (IS_COMBO, COMBO_LEVEL);

-- Buoc 3: Xoa index va cot combo tren VTQ_GROUP_TICKET_PLACE
DROP INDEX VTQ_GTP_IDX_COMBO;
ALTER TABLE VTQ_GROUP_TICKET_PLACE DROP (IS_SELECTED, USE_TIME, SURVEYOR_LOGINNAME, SURVEYOR_USERNAME);

-- Buoc 4: Xoa FK, index, cot combo tren VTQ_GROUP_TICKET
ALTER TABLE VTQ_GROUP_TICKET DROP CONSTRAINT VTQ_GROUP_TICKET_FK_CC;
DROP INDEX VTQ_GROUP_TICKET_IDX_COMBO;
ALTER TABLE VTQ_GROUP_TICKET DROP (IS_COMBO, COMBO_CONFIG_ID, COMBO_LEVEL, COMBO_OBJECT_TYPE);

-- Buoc 5: Xoa index va cot combo tren VTQ_VISIT_PLACE
DROP INDEX VTQ_VISIT_PLACE_IDX_ORG;
ALTER TABLE VTQ_VISIT_PLACE DROP (ORG_CODE, ORG_NAME, IS_COMBO_ENABLED);

-- Buoc 6: Xoa bang VTQ_COMBO_CONFIG (trigger + sequence + table)
DROP TRIGGER VTQ_COMBO_CONFIG_TRG;
DROP SEQUENCE VTQ_COMBO_CONFIG_SEQ;
DROP INDEX VTQ_COMBO_CONFIG_IDX1;
DROP INDEX VTQ_COMBO_CONFIG_UQ1;
DROP TABLE VTQ_COMBO_CONFIG;

COMMIT;
*/
