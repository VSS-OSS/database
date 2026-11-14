-- ============================================================================
-- 02 - INDEX TREN 2 BANG LON VTQ_PAYMENT, VTQ_TICKET - LIVE, schema VTQ_RS
-- !!! CHAY NGOAI GIO BAN VE !!!  Tao index tren bang lon co the khoa ghi (ban ve) den khi xong.
-- Script thu tao ONLINE (Oracle Enterprise: khong khoa ghi); ban khong ho tro (ORA-00439)
-- thi tao thuong (CO khoa ghi) -> vi vay van phai chay ngoai gio.
-- Tu kiem tra: chay lai khong loi, index da co thi bo qua.
-- PHAI chay xong 02 TRUOC khi bat QR (03): thieu index (3) moi lan xuat ve QR quet toan bang VTQ_TICKET.
-- ============================================================================
SET SERVEROUTPUT ON

-- 0. Kiem tra lai trung ma don. PHAI RA 0 DONG, co dong -> DUNG, bao dev.
SELECT PAYMENT_REQ_CODE, COUNT(*) AS SO_DONG
  FROM VTQ_PAYMENT
 WHERE PAY_FORM_TYPE = 7 AND PAYMENT_REQ_CODE IS NOT NULL AND NVL(IS_CANCEL, 0) = 0
 GROUP BY PAYMENT_REQ_CODE
HAVING COUNT(*) > 1;

DECLARE
    V NUMBER;
    PROCEDURE TAO_INDEX(P_NAME VARCHAR2, P_DDL VARCHAR2) IS
    BEGIN
        BEGIN
            EXECUTE IMMEDIATE P_DDL || ' ONLINE';
            DBMS_OUTPUT.PUT_LINE('Da tao ' || P_NAME || ' (ONLINE)');
        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -439 THEN
                    EXECUTE IMMEDIATE P_DDL;
                    DBMS_OUTPUT.PUT_LINE('Da tao ' || P_NAME || ' (khong ONLINE)');
                ELSE
                    RAISE;
                END IF;
        END;
    END;
BEGIN
    -- 1. Chong trung: moi ma don VPG chi 1 payment chuyen khoan hieu luc (lop chan cuoi chong xuat ve 2 lan / 1 lan tien).
    SELECT COUNT(*) INTO V FROM USER_INDEXES WHERE INDEX_NAME = 'VTQ_PAYMENT_UQ_VPG';
    IF V = 0 THEN
        TAO_INDEX('VTQ_PAYMENT_UQ_VPG', q'[CREATE UNIQUE INDEX VTQ_PAYMENT_UQ_VPG ON VTQ_PAYMENT (
    CASE WHEN PAY_FORM_TYPE = 7 AND PAYMENT_REQ_CODE IS NOT NULL AND NVL(IS_CANCEL, 0) = 0
         THEN PAYMENT_REQ_CODE ELSE NULL END)]');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Da co VTQ_PAYMENT_UQ_VPG - bo qua');
    END IF;

    -- 2. Tra cuu payment theo ma don (chi tao khi chua co index nao bat dau bang PAYMENT_REQ_CODE).
    SELECT COUNT(*) INTO V FROM USER_IND_COLUMNS
     WHERE TABLE_NAME = 'VTQ_PAYMENT' AND COLUMN_NAME = 'PAYMENT_REQ_CODE' AND COLUMN_POSITION = 1;
    IF V = 0 THEN
        TAO_INDEX('VTQ_PAYMENT_IDX_REQ_CODE', 'CREATE INDEX VTQ_PAYMENT_IDX_REQ_CODE ON VTQ_PAYMENT (PAYMENT_REQ_CODE)');
    ELSE
        DBMS_OUTPUT.PUT_LINE('VTQ_PAYMENT(PAYMENT_REQ_CODE) da co index - bo qua');
    END IF;

    -- 3. Tim ve theo payment (hau kiem sau xuat ve, in lai, huy payment mo coi).
    SELECT COUNT(*) INTO V FROM USER_IND_COLUMNS
     WHERE TABLE_NAME = 'VTQ_TICKET' AND COLUMN_NAME = 'PAYMENT_ID' AND COLUMN_POSITION = 1;
    IF V = 0 THEN
        TAO_INDEX('VTQ_TICKET_IDX_PAYMENT_ID', 'CREATE INDEX VTQ_TICKET_IDX_PAYMENT_ID ON VTQ_TICKET (PAYMENT_ID)');
    ELSE
        DBMS_OUTPUT.PUT_LINE('VTQ_TICKET(PAYMENT_ID) da co index - bo qua');
    END IF;
END;
/

-- KIEM TRA: phai thay VTQ_PAYMENT_UQ_VPG (UNIQUE) + 1 index PAYMENT_REQ_CODE + 1 index VTQ_TICKET(PAYMENT_ID), STATUS = VALID.
SELECT C.TABLE_NAME, C.INDEX_NAME, C.COLUMN_NAME, C.COLUMN_POSITION, I.UNIQUENESS, I.STATUS
  FROM USER_IND_COLUMNS C JOIN USER_INDEXES I ON I.INDEX_NAME = C.INDEX_NAME
 WHERE (C.TABLE_NAME = 'VTQ_PAYMENT' AND C.COLUMN_NAME = 'PAYMENT_REQ_CODE')
    OR (C.TABLE_NAME = 'VTQ_TICKET' AND C.COLUMN_NAME = 'PAYMENT_ID')
    OR C.INDEX_NAME = 'VTQ_PAYMENT_UQ_VPG';
