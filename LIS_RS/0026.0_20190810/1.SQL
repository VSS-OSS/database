INSERT INTO LIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('LIS.LIS_SAMPLE.IS_ALLOW_SET_BARCODE_FROM_HIS','0','Có lấy barcode do hệ thống HIS gửi sang hay không: 1. Có, 0. Không. Mặc định không');
INSERT INTO LIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('LIS.LIS_BARCODE.GENERATE_BARCODE.OPTION','3','Option sinh barcode khi gọi hệ thống HIS vào hàm sinh barcode:
1. Tự động tăng (Mỗi y lệnh một barcode)
2. Lấy theo mã điều trị của y lệnh
3. Tách theo phòng xử lý, cùng một phòng xử lý thì khác nhau, Các phòng xử lý khác nhau thì giống nhau (Trong một đợt chỉ định). Mặc đinh 3');