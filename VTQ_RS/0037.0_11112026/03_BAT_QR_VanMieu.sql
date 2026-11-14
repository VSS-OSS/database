-- ============================================================================
-- 03 - BAT THANH TOAN QR VPG CHO VAN MIEU (00000001) - LIVE
-- CHI CHAY KHI DA XONG: 01, 02, chep DLL + Web.config + file khoa, kiem tra sau deploy (README buoc 6) DAT.
-- Hieu luc sau <= 30 giay, khong restart IIS.
--   IS_ENABLED = 1  : app/web hien QR khi chon "Chuyen khoan" tai Van Mieu.
--   IS_REQUIRED = 0 : chuyen khoan KIEU CU (khong QR) van ban duoc (app cu chua cap nhat, web) -> an toan khi thi diem.
--   EXPIRES_MINUTES = 10 : han QR 10 phut.
-- Tien vao TK SHB cua Trung tam Van Mieu - Quoc Tu Giam -> CHI bat cho Van Mieu.
-- ============================================================================

MERGE INTO VTQ_VPG_PLACE_CONFIG T
USING (SELECT '00000001' AS PLACE_CODE FROM DUAL) S
   ON (T.PLACE_CODE = S.PLACE_CODE)
 WHEN MATCHED THEN
      UPDATE SET IS_ENABLED = 1, IS_REQUIRED = 0, EXPIRES_MINUTES = 10,
                 MODIFIER = 'DEPLOY', MODIFY_TIME = TO_NUMBER(TO_CHAR(SYSDATE + 7/24, 'YYYYMMDDHH24MISS'))
 WHEN NOT MATCHED THEN
      INSERT (PLACE_CODE, IS_ENABLED, IS_REQUIRED, EXPIRES_MINUTES, MODIFIER, MODIFY_TIME)
      VALUES ('00000001', 1, 0, 10, 'DEPLOY', TO_NUMBER(TO_CHAR(SYSDATE + 7/24, 'YYYYMMDDHH24MISS')));

UPDATE VTQ_VPG_PLACE_CONFIG
   SET IS_ENABLED = 1, MODIFIER = 'DEPLOY', MODIFY_TIME = TO_NUMBER(TO_CHAR(SYSDATE + 7/24, 'YYYYMMDDHH24MISS'))
 WHERE PLACE_CODE = '*';

COMMIT;

-- Mong doi: '*' IS_ENABLED = 1; '00000001' IS_ENABLED = 1, IS_REQUIRED = 0, EXPIRES_MINUTES = 10. Khong co dong nao khac.
SELECT * FROM VTQ_VPG_PLACE_CONFIG ORDER BY PLACE_CODE;
