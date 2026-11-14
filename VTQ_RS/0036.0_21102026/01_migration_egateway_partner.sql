-- =============================================================================
-- Viec 56227: CONG HOA DON (E-Invoice Workflow Orchestrator) - PHAN A: HA TANG
-- DB: Oracle (VTQ_RS)
-- =============================================================================
-- PHAM VI FILE NAY: chi them danh muc doi tac va cot luu tru.
--   KHONG doi cau hinh dia diem nao -> KHONG lam thay doi hanh vi he thong.
--   An toan chay bat cu luc nao, ke ca truoc ngay go-live.
--
-- Doi cau hinh dia diem sang Cong hoa don nam o file rieng: cutover_egateway_place.sql
--
-- CHAY LAI NHIEU LAN: an toan (idempotent), khong bao loi, khong tao du lieu trung.
-- =============================================================================


-- =============================================================================
-- 1) DANH MUC DOI TAC (DML - BAT BUOC COMMIT)
-- =============================================================================
-- LUU Y: day la DML. Buoc 2 la DDL nen Oracle tu commit, con buoc nay KHONG.
-- Chay nua chung roi dong session se ra tinh trang "co cot nhung khong co partner".
--
-- EINV_PARTNER_CODE theo quy uoc danh muc hien tai la ma 2 chu so:
--   '01' CID, '02' Viettel, '03' SoftDreams, '04' M-Invoice, '05' Nacencomm -> dung '06'.
-- Cot nay chi de hien thi; backend route hoan toan theo EINV_PARTNER_ID.
--
-- Bang VTQ_EINV_PARTNER chi co 3 cot NOT NULL: ID, EINV_PARTNER_CODE, EINV_PARTNER_NAME.

INSERT INTO VTQ_EINV_PARTNER
       (ID, CREATE_TIME, IS_ACTIVE, IS_DELETE, EINV_PARTNER_CODE, EINV_PARTNER_NAME)
SELECT 6,
       TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS')),
       1, 0,
       '06',
       'Cổng hóa đơn điện tử (E-Invoice Gateway)'
FROM   dual
WHERE  NOT EXISTS (SELECT 1 FROM VTQ_EINV_PARTNER WHERE ID = 6);

COMMIT;


-- =============================================================================
-- 2) COT LUU GATEWAY INVOICE ID (DDL - Oracle tu commit)
-- =============================================================================
-- BAT BUOC: API tai PDF la /api/v1/invoices/{id}/pdf/download voi {id} la UUID
-- do Cong tra ve, KHONG phai ma tra cuu. Khong luu thi khong xem/tai/in lai duoc chung tu.
--
-- Cot duoc doc/ghi bang SQL truc tiep nen KHONG can cap nhat EDMX.
--
-- Cot nullable, khong default -> Oracle 11g+ chi ghi metadata, chay tuc thi ke ca bang
-- vai chuc trieu dong. Van can DDL lock doc quyen: chay luc khong co transaction dai.

DECLARE
    v_count NUMBER;
BEGIN
    FOR r IN (SELECT 'VTQ_EINVOICE'       AS tab FROM dual UNION ALL
              SELECT 'VTQ_TICKET'         AS tab FROM dual UNION ALL
              SELECT 'VTQ_SERVICE_TICKET' AS tab FROM dual)
    LOOP
        SELECT COUNT(*) INTO v_count
        FROM   USER_TAB_COLUMNS
        WHERE  TABLE_NAME = r.tab AND COLUMN_NAME = 'EINV_GATEWAY_ID';

        IF v_count = 0 THEN
            EXECUTE IMMEDIATE 'ALTER TABLE ' || r.tab || ' ADD (EINV_GATEWAY_ID VARCHAR2(36))';
            DBMS_OUTPUT.PUT_LINE('Da them cot EINV_GATEWAY_ID vao ' || r.tab);
        ELSE
            DBMS_OUTPUT.PUT_LINE('Cot EINV_GATEWAY_ID da ton tai tren ' || r.tab || ' - bo qua');
        END IF;
    END LOOP;
END;
/

COMMENT ON COLUMN VTQ_EINVOICE.EINV_GATEWAY_ID       IS 'Viec 56227: gateway invoice id (UUID) cua Cong hoa don, dung de tai PDF/XML';
COMMENT ON COLUMN VTQ_TICKET.EINV_GATEWAY_ID         IS 'Viec 56227: gateway invoice id (UUID) cua Cong hoa don, dung de tai PDF/XML';
COMMENT ON COLUMN VTQ_SERVICE_TICKET.EINV_GATEWAY_ID IS 'Viec 56227: gateway invoice id (UUID) cua Cong hoa don, dung de tai PDF/XML';


-- =============================================================================
-- 3) KIEM TRA SAU KHI CHAY
-- =============================================================================
-- Ky vong: PARTNER_6 = 1 va COT_GATEWAY_ID = 3

SELECT (SELECT COUNT(*) FROM VTQ_EINV_PARTNER WHERE ID = 6)          AS PARTNER_6,
       (SELECT COUNT(*) FROM USER_TAB_COLUMNS
        WHERE  COLUMN_NAME = 'EINV_GATEWAY_ID'
          AND  TABLE_NAME IN ('VTQ_EINVOICE','VTQ_TICKET','VTQ_SERVICE_TICKET')) AS COT_GATEWAY_ID
FROM dual;

SELECT ID, EINV_PARTNER_CODE, EINV_PARTNER_NAME, IS_ACTIVE, IS_DELETE
FROM   VTQ_EINV_PARTNER ORDER BY ID;


-- =============================================================================
-- 4) WEB.CONFIG - lam song song, cho CA VTQ.API VA VTQ.QuartzScheduler
-- =============================================================================
--   <add key="MANAGER.Base.ApiConsumer.EInvoice.EGateway" value="<<endpoint cua moi truong>>"/>
--   <add key="MANAGER.Base.ApiConsumer.EInvoice.EGateway.TaxRate" value="KCT"/>
--
-- CANH BAO PROD: neu thieu key dau tien, code hien dang fallback ve endpoint TEST
-- (https://apiinv.hkpro.vn) va van chay binh thuong -> prod se ban hoa don sang he thong test
-- ma khong bao loi gi. Bat buoc cau hinh dung endpoint prod truoc khi go-live.
-- =============================================================================
