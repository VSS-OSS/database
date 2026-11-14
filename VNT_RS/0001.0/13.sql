COMMENT ON COLUMN VNT_PATIENT.ACCOUNT_STATUS IS 'Trạng thái mở tài khoản: 0 = Thành công, 1 = Thất bại, 2 = Đang xử lý , 3 = Tài khoản liên kết';
ALTER TABLE VNT_CLIENT ADD (
	API_KEY VARCHAR2(150)
);
commit;