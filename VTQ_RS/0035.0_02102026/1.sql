-- ============================================================================
-- MIGRATION SCRIPT: BANG MAN HINH THEO DIA DIEM (VTQ_SCREEN / VTQ_PLACE_SCREEN)
-- Database: Oracle (Schema: VTQ_RS)
-- Version: 1.0
-- Viec 57696 (muc 3): xu ly dut diem ORA-00942 tai VtqScreenGetManager.GetSdo
-- ============================================================================
-- CHAY TREN DB LIVE (da xac nhan 2026-10-02: live CHUA co 2 bang).
--   DB dev da co 2 bang nay (VTQ_PLACE_SCREEN 44 dong) - KHONG chay lai o dev.
-- CO CHE LOI:
--   API GET /api/VtqScreen/GetByPlace -> VtqScreenGetByPlaceFilter.cs chay SQL tho
--   KHONG tien to schema qua EF context (Web.config "Entities", user VTQ_RS).
--   => ORA-00942 chi xay ra khi DB ma API do tro toi KHONG co bang trong schema
--   VTQ_RS: khac DB/server voi DB dang xem, bang thuoc owner khac (thieu
--   GRANT/SYNONYM), hoac bang duoc tao sau thoi diem log loi.
--
-- ANH HUONG NGHIEP VU: KHONG. App hien khong chan man hinh theo danh sach nay
--   (ScreenStore.checkVtqScreenList luon tra true). Tao bang RONG la het loi;
--   khong can du lieu mau.
--
-- HUONG DAN SU DUNG:
--   0. Chay SECTION 0 (PRE-CHECK) tren DB bi loi de xac nhan nguyen nhan
--   1. Ket noi vao schema VTQ_RS, chay SECTION 1 (bang + sequence + trigger + index)
--   2. Chay SECTION 2 (VERIFY)
--   3. Neu can rollback, chay SECTION ROLLBACK o cuoi file
--   4. Khong can sua code / deploy DLL
-- ============================================================================


-- ============================================================================
-- SECTION 0: PRE-CHECK
-- ============================================================================
-- User dang ket noi (phai la VTQ_RS):
-- SELECT USER FROM DUAL;
--
-- Bang co ton tai o schema nao khong?
-- SELECT OWNER, TABLE_NAME FROM ALL_TABLES
--  WHERE TABLE_NAME IN ('VTQ_SCREEN', 'VTQ_PLACE_SCREEN');
--   - 0 dong                 => chay SECTION 1.
--   - Co nhung OWNER <> VTQ_RS => KHONG chay SECTION 1; xin DBA:
--       GRANT SELECT ON <OWNER>.VTQ_SCREEN TO VTQ_RS;
--       GRANT SELECT ON <OWNER>.VTQ_PLACE_SCREEN TO VTQ_RS;
--       CREATE SYNONYM VTQ_RS.VTQ_SCREEN FOR <OWNER>.VTQ_SCREEN;
--       CREATE SYNONYM VTQ_RS.VTQ_PLACE_SCREEN FOR <OWNER>.VTQ_PLACE_SCREEN;


-- ============================================================================
-- SECTION 1: TAO BANG
-- Cot/kieu lay dung theo SSDL trong VTQ.EFMODEL/DataModels/DataModel.edmx
-- ============================================================================

-- 1.1 Danh muc man hinh
CREATE TABLE VTQ_SCREEN (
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

    -- Ten man hinh hien thi
    SCREEN_NAME             VARCHAR2(200)    NOT NULL,

    -- Duong dan route trong App ETA (vd: /eta_ticket_sale/TicketSaleScreen)
    SCREEN_LINK             VARCHAR2(200)    NOT NULL,

    CONSTRAINT VTQ_SCREEN_PK PRIMARY KEY (ID)
);

CREATE SEQUENCE VTQ_SCREEN_SEQ
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER VTQ_SCREEN_TRG
    BEFORE INSERT ON VTQ_SCREEN
    FOR EACH ROW
BEGIN
    IF :NEW.ID IS NULL THEN
        SELECT VTQ_SCREEN_SEQ.NEXTVAL INTO :NEW.ID FROM DUAL;
    END IF;
END;
/

-- 1.2 Man hinh duoc dung tai tung dia diem
CREATE TABLE VTQ_PLACE_SCREEN (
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

    -- Ma dia diem (PMS)
    PMS_PLACE_CODE          VARCHAR2(10)     NOT NULL,

    -- FK -> VTQ_SCREEN.ID
    SCREEN_ID               NUMBER(19)       NOT NULL,

    ICON                    NUMBER(19),

    -- 1 = hien tren menu
    IS_MENU                 NUMBER(2),

    -- 1 = dung duoc khi chua dang nhap
    IS_ANONYMOUS            NUMBER(2),

    DISPLAY_ORDER           NUMBER(19),

    CONSTRAINT VTQ_PLACE_SCREEN_PK PRIMARY KEY (ID),
    CONSTRAINT VTQ_PLACE_SCREEN_FK1 FOREIGN KEY (SCREEN_ID)
        REFERENCES VTQ_SCREEN (ID)
);

CREATE SEQUENCE VTQ_PLACE_SCREEN_SEQ
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

CREATE OR REPLACE TRIGGER VTQ_PLACE_SCREEN_TRG
    BEFORE INSERT ON VTQ_PLACE_SCREEN
    FOR EACH ROW
BEGIN
    IF :NEW.ID IS NULL THEN
        SELECT VTQ_PLACE_SCREEN_SEQ.NEXTVAL INTO :NEW.ID FROM DUAL;
    END IF;
END;
/

-- Index: GetByPlace loc theo PMS_PLACE_CODE, sap theo DISPLAY_ORDER
CREATE INDEX VTQ_PLACE_SCREEN_IDX1
    ON VTQ_PLACE_SCREEN (PMS_PLACE_CODE, DISPLAY_ORDER);

-- Index cho FK (tranh lock bang con khi xoa VTQ_SCREEN)
CREATE INDEX VTQ_PLACE_SCREEN_IDX2
    ON VTQ_PLACE_SCREEN (SCREEN_ID);


-- ============================================================================
-- SECTION 2: VERIFY
-- ============================================================================
-- SELECT TABLE_NAME FROM USER_TABLES WHERE TABLE_NAME IN ('VTQ_SCREEN', 'VTQ_PLACE_SCREEN');
-- SELECT SEQUENCE_NAME FROM USER_SEQUENCES WHERE SEQUENCE_NAME IN ('VTQ_SCREEN_SEQ', 'VTQ_PLACE_SCREEN_SEQ');
-- SELECT TRIGGER_NAME, STATUS FROM USER_TRIGGERS WHERE TABLE_NAME IN ('VTQ_SCREEN', 'VTQ_PLACE_SCREEN');
--
-- Chay dung cau SQL cua GetSdo (phai tra 0 dong, KHONG loi ORA-00942):
-- SELECT S.ID, S.SCREEN_NAME, S.SCREEN_LINK, PS.ICON, PS.IS_MENU, PS.IS_ANONYMOUS, PS.DISPLAY_ORDER
--   FROM VTQ_SCREEN S JOIN VTQ_PLACE_SCREEN PS ON S.ID = PS.SCREEN_ID
--  WHERE PS.PMS_PLACE_CODE = '0001' ORDER BY PS.DISPLAY_ORDER;
--
-- Sau do: mo App ETA -> chon phong/diem ban -> log API khong con ORA-00942.


-- ============================================================================
-- SECTION ROLLBACK
-- ============================================================================
-- DROP TRIGGER VTQ_PLACE_SCREEN_TRG;
-- DROP SEQUENCE VTQ_PLACE_SCREEN_SEQ;
-- DROP TABLE VTQ_PLACE_SCREEN;
-- DROP TRIGGER VTQ_SCREEN_TRG;
-- DROP SEQUENCE VTQ_SCREEN_SEQ;
-- DROP TABLE VTQ_SCREEN;
