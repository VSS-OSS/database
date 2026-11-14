UPDATE LIS_CONFIG SET DESCRIPTION = ('Option sinh barcode khi gọi hệ thống HIS vào hàm sinh barcode:' || CHR(13) || CHR(10) ||
'1. Tự động tăng (Mỗi y lệnh một barcode)' || CHR(13) || CHR(10) || 
'2. Lấy theo mã điều trị của y lệnh' || CHR(13) || CHR(10) || 
'3. Tách theo phòng xử lý, cùng một phòng xử lý thì khác nhau, Các phòng xử lý khác nhau thì giống nhau (Trong một đợt chỉ định).' || CHR(13) || CHR(10)  || 
'4. Sinh theo định dạng DXXXX: trong đó D là ngày trong tuần (2,3,4,5,6,7,8). XXXX là stt tăng từ 1 - n trong ngày, độ dài của XXXX sẽ = giá trị của key cấu hình LIS.LIS_SAMPLE.BARCODE_LENGTH trừ cho 1.' || CHR(13) || CHR(10) || 
'5. Sinh theo định dạng YYMMDDXXXX: trong đó YY là hai số cuối của năm, MM là 2 số của tháng, DD là 2 số của ngày. XXXX là stt tăng từ 1 - n trong ngày, độ dài của XXXX sẽ = giá trị của key cấu hình LIS.LIS_SAMPLE.BARCODE_LENGTH trừ cho 6 (Cần set độ dài barcode > 6).')
WHERE KEY = 'LIS.LIS_BARCODE.GENERATE_BARCODE.OPTION';



UPDATE LIS_CONFIG SET DESCRIPTION = ('Option sinh barcode lúc có y lệnh xn được gửi từ HIS sang (Khi key cấu hình LIS.LIS_SAMPLE.IS_AUTO_CREATE_BARCODE = 1):' || CHR(13) || CHR(10) ||
'0 - Tự động tăng.' || CHR(13) || CHR(10) || 
'1 - Sinh theo mã điều trị của y lệnh.' || CHR(13) || CHR(10) || 
'2 - Sinh theo định dạng DXXXX: trong đó D là ngày trong tuần (2,3,4,5,6,7,8). XXXX là stt tăng từ 1 - n trong ngày, độ dài của XXXX sẽ = giá trị của key cấu hình LIS.LIS_SAMPLE.BARCODE_LENGTH trừ cho 1.' || CHR(13) || CHR(10)  || 
'3 - Sinh theo định dạng YYMMDDXXXX: trong đó YY là hai số cuối của năm, MM là 2 số của tháng, DD là 2 số của ngày. XXXX là stt tăng từ 1 - n trong ngày, độ dài của XXXX sẽ = giá trị của key cấu hình LIS.LIS_SAMPLE.BARCODE_LENGTH trừ cho 6 (Cần set độ dài barcode > 6)')
WHERE KEY = 'LIS.LIS_SAMPLE.CREATE_BARCODE_BY_TREATMENT_CODE';