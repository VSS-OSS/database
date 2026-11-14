-- ============================================================================
-- 04 - TAT KHAN THANH TOAN QR VPG (LIVE). Hieu luc sau <= 30 giay, khong restart.
-- Chi chan TAO QR MOI. Don khach DA tra tien van duoc ghi nhan (callback, tra trang thai) va van xuat ve.
-- Sau khi tat: chon "Chuyen khoan" tren app/web quay ve kieu cu (khong QR), tien mat/the binh thuong.
-- ============================================================================

UPDATE VTQ_VPG_PLACE_CONFIG
   SET IS_ENABLED = 0, MODIFIER = 'TAT_KHAN', MODIFY_TIME = TO_NUMBER(TO_CHAR(SYSDATE + 7/24, 'YYYYMMDDHH24MISS'))
 WHERE PLACE_CODE = '*';
COMMIT;

SELECT * FROM VTQ_VPG_PLACE_CONFIG ORDER BY PLACE_CODE;

-- Bat lai: chay lai 03_BAT_QR_VanMieu.sql.
