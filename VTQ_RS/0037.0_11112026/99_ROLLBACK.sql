-- ============================================================================
-- 99 - ROLLBACK DB VPG (LIVE)
-- BUOC 1 (luon lam): TAT QR - chay 04_TAT_KHAN.sql. Du de dung tinh nang, KHONG mat du lieu.
-- BUOC 2 (chi khi bat buoc go han): da co don that (tien that) thi KHONG xoa bang - giu lam chung tu doi soat.
--   Kiem tra truoc: cau duoi ra 0 thi moi duoc xoa.
-- ============================================================================

SELECT COUNT(*) AS SO_DON_DA_TRA_TIEN FROM VTQ_VPG_ORDER WHERE PAID_TIME IS NOT NULL;

-- Go index tren bang cu (code cu khong dung; giu lai cung khong anh huong):
-- DROP INDEX VTQ_TICKET_IDX_PAYMENT_ID;
-- DROP INDEX VTQ_PAYMENT_IDX_REQ_CODE;
-- DROP INDEX VTQ_PAYMENT_UQ_VPG;
-- (Chi DROP index do 02 tao - ten nhu tren. Index co san truoc do thi giu nguyen.)

-- Go bang VPG (chi khi SO_DON_DA_TRA_TIEN = 0):
-- DROP TRIGGER VTQ_VPG_ORDER_LOG_TRG;
-- DROP SEQUENCE VTQ_VPG_ORDER_LOG_SEQ;
-- DROP TABLE VTQ_VPG_ORDER_LOG CASCADE CONSTRAINTS;
-- DROP TRIGGER VTQ_VPG_ORDER_TRG;
-- DROP SEQUENCE VTQ_VPG_ORDER_SEQ;
-- DROP TABLE VTQ_VPG_ORDER CASCADE CONSTRAINTS;
-- DROP TABLE VTQ_VPG_PLACE_CONFIG CASCADE CONSTRAINTS;
