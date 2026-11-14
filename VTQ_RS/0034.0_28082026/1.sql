-- ============================================================================
-- MIGRATION SCRIPT: PHIEN DANG NHAP THEO THIET BI (1 TAI KHOAN - 1 THIET BI)
-- Database: Oracle (Schema: VTQ_RS)
-- Version: 1.0
-- Viec 54891: ETA - Yeu cau tai khoan chi dang nhap va hoat dong tren 1 thiet bi
-- ============================================================================
-- HUONG DAN SU DUNG:
--   1. Ket noi vao schema VTQ_RS
--   2. Chay SECTION 1 (tao bang + sequence + trigger + index)
--   3. Chay SECTION 2 (VERIFY) de kiem tra ket qua
--   4. Neu can rollback, chay SECTION ROLLBACK o cuoi file
--   5. EDMX da duoc cap nhat bang tay trong source (khong can Update Model)
-- ============================================================================


-- ============================================================================
-- SECTION 1: TAO BANG VTQ_DEVICE_SESSION
-- Moi tai khoan chi co toi da 1 ban ghi STATUS = 1 (dang hoat dong).
-- App ETA goi Register sau khi dang nhap ACS thanh cong, goi Heartbeat dinh ky.
-- ============================================================================

CREATE TABLE VTQ_DEVICE_SESSION (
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

    -- Tai khoan dang nhap (ACS LoginName)
    LOGIN_NAME              VARCHAR2(50)     NOT NULL,

    -- Ten hien thi cua tai khoan (de web quan tri khoi phai join sang ACS)
    USER_NAME               VARCHAR2(250),

    -- Dinh danh thiet bi do App sinh (androidId/serial + fallback uuid luu may)
    DEVICE_ID               VARCHAR2(200)    NOT NULL,

    -- Ten thiet bi hien thi cho admin: "Sunmi V2 (P123456)"
    DEVICE_NAME             VARCHAR2(250),

    -- Ma ung dung: ETA (de sau nay mo rong cho ung dung khac)
    APP_CODE                VARCHAR2(50),

    -- TokenCode ACS cua phien (phuc vu tra cuu/doi soat, khong dung de xac thuc)
    TOKEN_CODE              VARCHAR2(200),

    -- Dia diem dang lam viec tai thoi diem dang nhap (neu App da chon phong/diem)
    PLACE_CODE              VARCHAR2(50),

    -- Thoi diem dang nhap (yyyyMMddHHmmss)
    LOGIN_TIME              NUMBER(14),

    -- Lan cuoi thiet bi con lien lac voi may chu (Register/Heartbeat)
    LAST_ACTIVE_TIME        NUMBER(14),

    -- So ve offline chua dong bo ma thiet bi bao cao o lan lien lac gan nhat.
    -- > 0 => chan thiet bi moi dang nhap (BR-02).
    PENDING_OFFLINE_COUNT   NUMBER(19)       DEFAULT 0,

    -- Thoi diem bao cao so ve offline gan nhat
    PENDING_REPORT_TIME     NUMBER(14),

    -- 1 = dang hoat dong, 2 = bi thiet bi khac chiem, 3 = admin go, 4 = tu dang xuat
    STATUS                  NUMBER(2)        DEFAULT 1,

    -- Ly do ket thuc phien: 2 = bi chiem, 3 = admin go, 4 = tu dang xuat
    END_TYPE                NUMBER(2),

    -- Thoi diem ket thuc phien
    END_TIME                NUMBER(14),

    -- Ai ket thuc phien (loginname admin, hoac chinh tai khoan khi tu dang xuat)
    END_BY                  VARCHAR2(50),

    -- Thiet bi da chiem phien nay (khi END_TYPE = 2)
    END_DEVICE_ID           VARCHAR2(200),

    CONSTRAINT VTQ_DEVICE_SESSION_PK PRIMARY KEY (ID)
);

-- Sequence cho auto-increment ID
CREATE SEQUENCE VTQ_DEVICE_SESSION_SEQ
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

-- Trigger auto-increment (tuong thich Oracle 11g+)
CREATE OR REPLACE TRIGGER VTQ_DEVICE_SESSION_TRG
    BEFORE INSERT ON VTQ_DEVICE_SESSION
    FOR EACH ROW
BEGIN
    IF :NEW.ID IS NULL THEN
        SELECT VTQ_DEVICE_SESSION_SEQ.NEXTVAL INTO :NEW.ID FROM DUAL;
    END IF;
END;
/

-- Index: tim phien dang hoat dong cua 1 tai khoan (truy van moi lan dang nhap)
CREATE INDEX VTQ_DEVICE_SESSION_IDX1
    ON VTQ_DEVICE_SESSION (LOGIN_NAME, STATUS);

-- Index: tra cuu theo thiet bi (heartbeat)
CREATE INDEX VTQ_DEVICE_SESSION_IDX2
    ON VTQ_DEVICE_SESSION (DEVICE_ID, STATUS);

-- Unique: moi tai khoan chi co 1 phien STATUS = 1 (chua xoa).
-- Dung function-based index vi Oracle khong ho tro partial index (WHERE clause):
-- cac ban ghi STATUS <> 1 hoac da xoa cho ra NULL => khong bi rang buoc.
CREATE UNIQUE INDEX VTQ_DEVICE_SESSION_UQ1
    ON VTQ_DEVICE_SESSION (
        CASE WHEN NVL(IS_DELETE, 0) = 0 AND STATUS = 1 THEN LOGIN_NAME ELSE NULL END
    );

COMMENT ON TABLE  VTQ_DEVICE_SESSION                        IS 'Phien dang nhap theo thiet bi cua App ETA - 1 tai khoan chi hoat dong tren 1 thiet bi';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.LOGIN_NAME              IS 'Tai khoan ACS dang giu phien';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.DEVICE_ID               IS 'Dinh danh thiet bi do App sinh va luu co dinh tren may';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.DEVICE_NAME             IS 'Ten thiet bi hien thi cho admin';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.APP_CODE                IS 'Ma ung dung giu phien, vd ETA';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.LAST_ACTIVE_TIME        IS 'Lan cuoi thiet bi lien lac voi may chu (Register/Heartbeat)';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.PENDING_OFFLINE_COUNT   IS 'So ve offline chua dong bo thiet bi bao cao gan nhat; > 0 thi chan thiet bi moi';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.STATUS                  IS '1 = dang hoat dong, 2 = bi thiet bi khac chiem, 3 = admin go, 4 = tu dang xuat';
COMMENT ON COLUMN VTQ_DEVICE_SESSION.END_TYPE                IS 'Ly do ket thuc phien: 2 = bi chiem, 3 = admin go, 4 = tu dang xuat';


-- ============================================================================
-- SECTION 2: VERIFY
-- ============================================================================

-- Cau truc bang
-- SELECT COLUMN_NAME, DATA_TYPE, DATA_LENGTH, DATA_PRECISION, DATA_SCALE, NULLABLE
--   FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'VTQ_DEVICE_SESSION' ORDER BY COLUMN_ID;

-- Sequence + trigger + index
-- SELECT SEQUENCE_NAME FROM USER_SEQUENCES WHERE SEQUENCE_NAME = 'VTQ_DEVICE_SESSION_SEQ';
-- SELECT TRIGGER_NAME, STATUS FROM USER_TRIGGERS WHERE TABLE_NAME = 'VTQ_DEVICE_SESSION';
-- SELECT INDEX_NAME, UNIQUENESS FROM USER_INDEXES WHERE TABLE_NAME = 'VTQ_DEVICE_SESSION';

-- Smoke test (nho ROLLBACK sau khi chay):
-- INSERT INTO VTQ_DEVICE_SESSION (LOGIN_NAME, DEVICE_ID, DEVICE_NAME, APP_CODE, LOGIN_TIME, LAST_ACTIVE_TIME, STATUS)
--      VALUES ('test01', 'DEVICE-A', 'May test A', 'ETA', 20260824090000, 20260824090000, 1);
-- INSERT INTO VTQ_DEVICE_SESSION (LOGIN_NAME, DEVICE_ID, DEVICE_NAME, APP_CODE, LOGIN_TIME, LAST_ACTIVE_TIME, STATUS)
--      VALUES ('test01', 'DEVICE-B', 'May test B', 'ETA', 20260824090100, 20260824090100, 1);
--   => Lenh thu 2 PHAI loi ORA-00001 (unique VTQ_DEVICE_SESSION_UQ1) - dung nhu thiet ke.
-- ROLLBACK;


-- ============================================================================
-- SECTION ROLLBACK
-- ============================================================================
-- DROP TRIGGER VTQ_DEVICE_SESSION_TRG;
-- DROP SEQUENCE VTQ_DEVICE_SESSION_SEQ;
-- DROP TABLE VTQ_DEVICE_SESSION CASCADE CONSTRAINTS;
