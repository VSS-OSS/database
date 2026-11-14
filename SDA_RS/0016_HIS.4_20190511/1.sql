WHENEVER SQLERROR EXIT FAILURE

INSERT INTO SDA_CONFIG_APP (KEY,DEFAULT_VALUE,VALUE_TYPE,DESCRIPTION,APP_CODE) VALUES ('CONFIG_KEY__MODULE_CAMERA__SHORTCUT_KEY','','string','Cấu hình phím tắt cho chức năng "chụp ảnh". Đặt giá trị là chuỗi key phím tắt cần gán cho nút, vd: F2. Mặc định sẽ nhận phím tắt F1.','HIS');
UPDATE SDA_CONFIG_APP SET DESCRIPTION = 'Cấu hình tự động in mps262
1: Tự động in.2: Tự động in nhưng cho phép chọn máy in. Khác: Xem trước in' WHERE KEY = 'CONFIG_KEY__CHE_DO_IN_CONG_KHAI_THUOC_BENH_NHAN';