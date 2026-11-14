-- =============================================================================
-- Viec 56640: KIEM SOAT VE & TRA CUU HOA DON - MIGRATION
-- DB: Oracle (VTQ_RS)
-- =============================================================================
-- PHAM VI: chi THEM COT nullable, khong default, khong doi du lieu.
--   Oracle 11g+: ADD cot nullable khong default chi ghi metadata -> chay tuc thi ke ca bang lon.
--   Van can DDL lock doc quyen: chay luc khong co transaction dai (xem precheck_56640.sql muc C).
--
-- CHAY LAI NHIEU LAN: an toan (idempotent), cot da co thi bo qua.
--
-- Cot duoc doc/ghi bang SQL truc tiep nen KHONG cap nhat EDMX (giong EINV_GATEWAY_ID - Viec 56227).
-- => DB thieu cot khong lam hong ban ve: chi cac lenh ghi moi bi loi va da duoc bat loi rieng.
--
-- THU TU DEPLOY BAT BUOC:
--   1. migration_egateway_partner.sql  (cot EINV_GATEWAY_ID - LIVE 20/10/2026 CHUA CO)
--   2. file nay
--   3. idx_report_statistic.sql        (index (PMS_PLACE_CODE, EXPORT_TIME) cho API kiem soat ve)
--   4. Moi chep DLL (VTQ.API + VTQ.QuartzScheduler)
-- =============================================================================

SET SERVEROUTPUT ON

-- =============================================================================
-- 0) KIEM TRA TIEN DE: cot EINV_GATEWAY_ID (Viec 56227)
-- =============================================================================
-- ServiceEinvoiceIssuer UPDATE cot nay sau khi phat hanh HD ve DV. Thieu cot -> DUNG LAI,
-- chay migration_egateway_partner.sql truoc. (Code moi co nhanh du phong luu so HD bang
-- cac cot co ban, nhung khong duoc dua vao nhanh du phong de van hanh lau dai.)

DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM   USER_TAB_COLUMNS
    WHERE  TABLE_NAME = 'VTQ_SERVICE_TICKET' AND COLUMN_NAME = 'EINV_GATEWAY_ID';

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('CANH BAO: VTQ_SERVICE_TICKET CHUA CO EINV_GATEWAY_ID. '
            || 'Chay migration_egateway_partner.sql TRUOC khi deploy DLL.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('OK: da co EINV_GATEWAY_ID');
    END IF;
END;
/


-- =============================================================================
-- 1) THEM COT
-- =============================================================================
--   VTQ_SERVICE_TICKET.SURVEYOR_LOGINNAME / SURVEYOR_USERNAME
--       Nguoi soat ve DV (VtqService/Use). Cung kieu voi VTQ_TICKET_PLACE.
--   VTQ_SERVICE_TICKET.GDT_CODE
--       Ma cua CQT (mccqt) CID tra ve khi phat hanh HD co ma. Cung kieu voi VTQ_TICKET.GDT_CODE.
--   VTQ_TICKET_PLACE.CHECK_CONTROLLER_CODE / VTQ_GROUP_TICKET_PLACE.CHECK_CONTROLLER_CODE
--       Ma cong (VTQ_CONTROLLER.CONTROLLER_CODE) da soat ve qua InGate. Chi co gia tri khi phan mem
--       cong gui ControllerCode. Ma cong chi duy nhat TRONG 1 DIA DIEM -> JOIN phai kem PMS_PLACE_CODE.
--
-- Khong them CHECK_CONTROLLER_CODE cho VTQ_SERVICE_TICKET: chua co luong nao soat ve DV qua cong.

DECLARE
    PROCEDURE add_col(p_table VARCHAR2, p_col VARCHAR2, p_type VARCHAR2) IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count
        FROM   USER_TAB_COLUMNS
        WHERE  TABLE_NAME = p_table AND COLUMN_NAME = p_col;

        IF v_count = 0 THEN
            EXECUTE IMMEDIATE 'ALTER TABLE ' || p_table || ' ADD (' || p_col || ' ' || p_type || ')';
            DBMS_OUTPUT.PUT_LINE('Da them ' || p_table || '.' || p_col);
        ELSE
            DBMS_OUTPUT.PUT_LINE('Bo qua ' || p_table || '.' || p_col || ' (da co)');
        END IF;
    END;
BEGIN
    add_col('VTQ_SERVICE_TICKET',     'SURVEYOR_LOGINNAME',    'VARCHAR2(50)');
    add_col('VTQ_SERVICE_TICKET',     'SURVEYOR_USERNAME',     'VARCHAR2(100)');
    add_col('VTQ_SERVICE_TICKET',     'GDT_CODE',              'VARCHAR2(50)');
    add_col('VTQ_TICKET_PLACE',       'CHECK_CONTROLLER_CODE', 'VARCHAR2(50)');
    add_col('VTQ_GROUP_TICKET_PLACE', 'CHECK_CONTROLLER_CODE', 'VARCHAR2(50)');
END;
/

COMMENT ON COLUMN VTQ_SERVICE_TICKET.SURVEYOR_LOGINNAME        IS 'Viec 56640: tai khoan soat ve DV';
COMMENT ON COLUMN VTQ_SERVICE_TICKET.SURVEYOR_USERNAME         IS 'Viec 56640: ten nguoi soat ve DV';
COMMENT ON COLUMN VTQ_SERVICE_TICKET.GDT_CODE                  IS 'Viec 56640: ma cua CQT (mccqt) cua HD ve DV';
COMMENT ON COLUMN VTQ_TICKET_PLACE.CHECK_CONTROLLER_CODE       IS 'Viec 56640: ma cong soat ve (VTQ_CONTROLLER.CONTROLLER_CODE, kem PMS_PLACE_CODE)';
COMMENT ON COLUMN VTQ_GROUP_TICKET_PLACE.CHECK_CONTROLLER_CODE IS 'Viec 56640: ma cong soat lan dau (VTQ_CONTROLLER.CONTROLLER_CODE, kem PMS_PLACE_CODE)';


-- =============================================================================
-- 2) KIEM TRA SAU KHI CHAY
-- =============================================================================
-- Ky vong: 5 dong, HIEN_TRANG khac '-- KHONG CO --'.

SELECT n.TAB, n.COL,
       NVL2(c.COLUMN_NAME, c.DATA_TYPE || '(' || c.CHAR_LENGTH || ')', '-- KHONG CO --') AS HIEN_TRANG
FROM  (SELECT 'VTQ_SERVICE_TICKET' TAB, 'SURVEYOR_LOGINNAME' COL FROM dual UNION ALL
       SELECT 'VTQ_SERVICE_TICKET',     'SURVEYOR_USERNAME'      FROM dual UNION ALL
       SELECT 'VTQ_SERVICE_TICKET',     'GDT_CODE'               FROM dual UNION ALL
       SELECT 'VTQ_TICKET_PLACE',       'CHECK_CONTROLLER_CODE'  FROM dual UNION ALL
       SELECT 'VTQ_GROUP_TICKET_PLACE', 'CHECK_CONTROLLER_CODE'  FROM dual) n
LEFT JOIN USER_TAB_COLS c ON c.TABLE_NAME = n.TAB AND c.COLUMN_NAME = n.COL
ORDER BY 1, 2;


-- =============================================================================
-- 3) GO BO (chi khi can rollback hoan toan - mat du lieu da ghi vao cac cot nay)
-- =============================================================================
-- ALTER TABLE VTQ_SERVICE_TICKET     DROP (SURVEYOR_LOGINNAME, SURVEYOR_USERNAME, GDT_CODE);
-- ALTER TABLE VTQ_TICKET_PLACE       DROP (CHECK_CONTROLLER_CODE);
-- ALTER TABLE VTQ_GROUP_TICKET_PLACE DROP (CHECK_CONTROLLER_CODE);
