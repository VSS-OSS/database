ALTER TABLE HIS_SERE_SERV ADD
(
  IS_NURSE_EXECUTED NUMBER(2,0),
  NURSE_EXECUTE_TIME NUMBER(14,0),
  NURSE_EXECUTE_LOGINNAME VARCHAR2(50 BYTE),
  NURSE_EXECUTE_USERNAME VARCHAR2(100 BYTE)
);

COMMENT ON COLUMN HIS_SERE_SERV.IS_NURSE_EXECUTED IS 'Dieu duong buong benh da thuc hien y lenh CLS: 1 = da thuc hien, NULL = chua. Danh dau tay tren man Thuc hien y lenh CLS, khong phu thuoc trang thai xu ly / tra ket qua cua phong CLS';
COMMENT ON COLUMN HIS_SERE_SERV.NURSE_EXECUTE_TIME IS 'Thoi gian dieu duong thuc hien y lenh CLS (yyyyMMddHHmmss). Chi co gia tri khi IS_NURSE_EXECUTED = 1';
COMMENT ON COLUMN HIS_SERE_SERV.NURSE_EXECUTE_LOGINNAME IS 'Tai khoan nguoi danh dau da thuc hien y lenh CLS';
COMMENT ON COLUMN HIS_SERE_SERV.NURSE_EXECUTE_USERNAME IS 'Ten nguoi danh dau da thuc hien y lenh CLS';