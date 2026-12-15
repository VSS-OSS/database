-- =============================================================================
-- DONG BO BACKEND VTQ VOI BAN DANG CHAY TREN MAY TEST (28/11/2026)
-- DB: Oracle (VTQ_RS)
-- =============================================================================
-- Mo hinh EF (DataModel.edmx) ban dang chay cho phep BUYER_TAX_CODE de trong
-- (ban le khong co ma so thue nguoi mua) o hai bang:
--   VTQ_EINVOICE.BUYER_TAX_CODE
--   VTQ_EINVOICE_INFO.BUYER_TAX_CODE
-- Script 0017.0 va 0031.0 tao hai cot nay NOT NULL -> bo rang buoc NOT NULL.
--
-- Bang VTQ_DEVICE_SESSION (0034.0) va cac bang VPG (0037.0) da co script tu truoc.
--
-- CHAY LAI NHIEU LAN: an toan, chi doi khi cot dang NOT NULL.
-- =============================================================================

-- Kiem tra (chay tay, khong dua vao DUT): ca hai dong phai NULLABLE = 'Y'
-- SELECT TABLE_NAME, COLUMN_NAME, NULLABLE
-- FROM   USER_TAB_COLUMNS
-- WHERE  TABLE_NAME IN ('VTQ_EINVOICE', 'VTQ_EINVOICE_INFO') AND COLUMN_NAME = 'BUYER_TAX_CODE'

DECLARE
    PROCEDURE CHO_PHEP_NULL(P_TABLE VARCHAR2, P_COLUMN VARCHAR2) IS
        V_NULLABLE VARCHAR2(1);
    BEGIN
        SELECT NULLABLE INTO V_NULLABLE
        FROM   USER_TAB_COLUMNS
        WHERE  TABLE_NAME = P_TABLE AND COLUMN_NAME = P_COLUMN;
        IF V_NULLABLE = 'N' THEN
            EXECUTE IMMEDIATE 'ALTER TABLE ' || P_TABLE || ' MODIFY ' || P_COLUMN || ' NULL';
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN NULL;
    END;
BEGIN
    CHO_PHEP_NULL('VTQ_EINVOICE', 'BUYER_TAX_CODE');
    CHO_PHEP_NULL('VTQ_EINVOICE_INFO', 'BUYER_TAX_CODE');
END;
/
