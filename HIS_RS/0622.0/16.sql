-- TK-589 (BV Phu San Me Kong): Don dat hang nha cung cap co gui mail
-- (1) Cot moi cho dong don dat hang: Khan, Thau, Ghi chu dong
-- (2) Cot so phien ban cua don, phuc vu chuc nang Thay doi don mua hang
-- (3) Dau "Hang moi" o danh muc loai thuoc, loai vat tu
-- Cot moi deu de trong voi du lieu cu, khoa quy trinh tat thi khong doc toi.
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

DECLARE
  V_COUNT NUMBER;
BEGIN
  SELECT COUNT(1) INTO V_COUNT FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'HIS_SUPPLY_ORDER_DETAIL' AND COLUMN_NAME = 'IS_URGENT';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_SUPPLY_ORDER_DETAIL ADD IS_URGENT NUMBER(2, 0)';
  END IF;

  SELECT COUNT(1) INTO V_COUNT FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'HIS_SUPPLY_ORDER_DETAIL' AND COLUMN_NAME = 'IS_BID';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_SUPPLY_ORDER_DETAIL ADD IS_BID NUMBER(2, 0)';
  END IF;

  SELECT COUNT(1) INTO V_COUNT FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'HIS_SUPPLY_ORDER_DETAIL' AND COLUMN_NAME = 'NOTE';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_SUPPLY_ORDER_DETAIL ADD NOTE VARCHAR2(1000 BYTE)';
  END IF;

  SELECT COUNT(1) INTO V_COUNT FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'HIS_SUPPLY_ORDER' AND COLUMN_NAME = 'ORDER_VERSION';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_SUPPLY_ORDER ADD ORDER_VERSION NUMBER(5, 0) DEFAULT 1';
  END IF;

  SELECT COUNT(1) INTO V_COUNT FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'HIS_MEDICINE_TYPE' AND COLUMN_NAME = 'IS_NEW_ITEM';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_MEDICINE_TYPE ADD IS_NEW_ITEM NUMBER(2, 0)';
  END IF;

  SELECT COUNT(1) INTO V_COUNT FROM USER_TAB_COLUMNS WHERE TABLE_NAME = 'HIS_MATERIAL_TYPE' AND COLUMN_NAME = 'IS_NEW_ITEM';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'ALTER TABLE HIS_MATERIAL_TYPE ADD IS_NEW_ITEM NUMBER(2, 0)';
  END IF;
END;
/

COMMENT ON COLUMN HIS_SUPPLY_ORDER_DETAIL.IS_URGENT IS '1: mat hang can giao gap, in noi bat tren don gui nha cung cap. De trong: binh thuong'
/

COMMENT ON COLUMN HIS_SUPPLY_ORDER_DETAIL.IS_BID IS '1: mat hang thuoc goi thau con hieu luc tai thoi diem luu don. De trong: khong thuoc goi thau nao'
/

COMMENT ON COLUMN HIS_SUPPLY_ORDER_DETAIL.NOTE IS 'Ghi chu rieng cua dong don, nguoi lap phieu nhap, toi da 1000 byte'
/

COMMENT ON COLUMN HIS_SUPPLY_ORDER.ORDER_VERSION IS 'So phien ban cua don, bat dau 1. Moi lan Thay doi don mua hang tang 1, dau don va cac dong cua phien ban truoc chuyen sang HIS_SUPPLY_ORDER_VER, HIS_SUPPLY_ORDER_VER_DT'
/

COMMENT ON COLUMN HIS_MEDICINE_TYPE.IS_NEW_ITEM IS '1: hang moi dua vao su dung, hien dau o man Phieu don dat hang. De trong: khong phai hang moi'
/

COMMENT ON COLUMN HIS_MATERIAL_TYPE.IS_NEW_ITEM IS '1: hang moi dua vao su dung, hien dau o man Phieu don dat hang. De trong: khong phai hang moi'
/

-- Bat khoa MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION thi y nghia 3 cot duoi doi: ghi luc luu phieu, khong phai luc xac nhan dat

COMMENT ON COLUMN HIS_SUPPLY_ORDER.ORDER_TIME IS 'Khoa MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION = 1: ngay dat mua, nguoi lap phieu nhap o man Phieu don dat hang, ghi ngay khi luu phieu, xac nhan dat khong ghi de. Khac 1: thoi diem xac nhan dat'
/

COMMENT ON COLUMN HIS_SUPPLY_ORDER.ORDER_LOGINNAME IS 'Khoa MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION = 1: tai khoan lap phieu, ghi ngay khi luu phieu. Khac 1: tai khoan xac nhan dat'
/

COMMENT ON COLUMN HIS_SUPPLY_ORDER.ORDER_USERNAME IS 'Khoa MOS.HIS_SUPPLY_ORDER.PROCESS_OPTION = 1: ten nguoi lap phieu, ghi ngay khi luu phieu. Khac 1: ten nguoi xac nhan dat'
/
