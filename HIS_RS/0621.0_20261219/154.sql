-- May can lam sang (HIS_MACHINE): do dai truong theo Mau 06/DM Phu luc II Thong tu 12/2026/TT-BTC
-- (Danh muc thiet bi y te de thuc hien dich vu ky thuat, ap dung tu 01/04/2026).
--   SYMBOL (KY_HIEU)  : VARCHAR2(1000 BYTE) -> VARCHAR2(1024 CHAR)  (TT12: toi da 1024 ky tu)
--   SERIAL_NUMBER     : VARCHAR2(200 BYTE)  -> VARCHAR2(500 CHAR)   (TT12: MA_MAY khong gioi han; he thong nhieu may
--                                                                   ghi moi serial cach nhau ';' theo CV 3055/BHXH-TTKS)
--   CIRCULATION_NUMBER: giu nguyen (TT12: SO_LUU_HANH toi da 20 ky tu, phan mem chan 20; khong thu hep cot de giu du lieu cu)
-- DB AL32UTF8: chu co dau chiem 2-3 byte nen khai bao theo CHAR de dung so ky tu.
-- Chi noi rong cot (khong mat du lieu). Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

-- (1) SYMBOL -> 1024 CHAR (chi sua khi cot dang nho hon hoac dang tinh theo BYTE)

DECLARE
  V_COUNT NUMBER;
BEGIN
  SELECT COUNT(*) INTO V_COUNT
    FROM USER_TAB_COLUMNS
   WHERE TABLE_NAME = 'HIS_MACHINE'
     AND COLUMN_NAME = 'SYMBOL'
     AND (CHAR_USED = 'B' OR CHAR_LENGTH < 1024);
  IF V_COUNT > 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_MACHINE MODIFY (SYMBOL VARCHAR2(1024 CHAR))';
  END IF;
END;
/

-- (2) SERIAL_NUMBER -> 500 CHAR

DECLARE
  V_COUNT NUMBER;
BEGIN
  SELECT COUNT(*) INTO V_COUNT
    FROM USER_TAB_COLUMNS
   WHERE TABLE_NAME = 'HIS_MACHINE'
     AND COLUMN_NAME = 'SERIAL_NUMBER'
     AND (CHAR_USED = 'B' OR CHAR_LENGTH < 500);
  IF V_COUNT > 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_MACHINE MODIFY (SERIAL_NUMBER VARCHAR2(500 CHAR))';
  END IF;
END;
/

-- (3) Bien dich lai cac doi tuong phu thuoc HIS_MACHINE dang INVALID
--     (V_HIS_MACHINE, V_HIS_SERE_SERV_2, V_HIS_SERE_SERV_TEIN, V_HIS_SERVICE_REQ_8, trigger HIS_MACHINE_1/2...)

BEGIN
  FOR R IN (SELECT DISTINCT O.OBJECT_NAME, O.OBJECT_TYPE
              FROM USER_OBJECTS O
              JOIN USER_DEPENDENCIES D ON D.NAME = O.OBJECT_NAME AND D.TYPE = O.OBJECT_TYPE
             WHERE D.REFERENCED_NAME = 'HIS_MACHINE'
               AND O.STATUS = 'INVALID'
               AND O.OBJECT_TYPE IN ('VIEW', 'TRIGGER', 'PACKAGE BODY', 'PROCEDURE', 'FUNCTION')) LOOP
    BEGIN
      IF R.OBJECT_TYPE = 'PACKAGE BODY' THEN
        EXECUTE IMMEDIATE 'ALTER PACKAGE "' || R.OBJECT_NAME || '" COMPILE BODY';
      ELSE
        EXECUTE IMMEDIATE 'ALTER ' || R.OBJECT_TYPE || ' "' || R.OBJECT_NAME || '" COMPILE';
      END IF;
    EXCEPTION
      WHEN OTHERS THEN NULL;
    END;
  END LOOP;
END;
/
