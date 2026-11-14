UPDATE LIS_CONFIG SET DESCRIPTION = ('Option sinh barcode khi gọi hệ thống HIS vào hàm sinh barcode:' || CHR(13) || CHR(10) ||
'1. Tự động tăng (Mỗi y lệnh một barcode)' || CHR(13) || CHR(10) || 
'2. Lấy theo mã điều trị của y lệnh' || CHR(13) || CHR(10) || 
'3. Tách theo phòng xử lý, cùng một phòng xử lý thì khác nhau, Các phòng xử lý khác nhau thì giống nhau (Trong một đợt chỉ định).' || CHR(13) || CHR(10)  || 
'4. Sinh theo định dạng DXXXX: trong đó D là ngày trong tuần (2,3,4,5,6,7,8). XXXX là stt tăng từ 1 - n trong ngày, độ dài của XXXX sẽ = giá trị của key cấu hình LIS.LIS_SAMPLE.BARCODE_LENGTH trừ cho 1.' || CHR(13) || CHR(10) || 
'5. Sinh theo định dạng YYMMDDXXXX: trong đó YY là hai số cuối của năm, MM là 2 số của tháng, DD là 2 số của ngày. XXXX là stt tăng từ 1 - n trong ngày, độ dài của XXXX sẽ = giá trị của key cấu hình LIS.LIS_SAMPLE.BARCODE_LENGTH trừ cho 6 (Cần set độ dài barcode > 6).' || CHR(13) || CHR(10) || 
'6. Sinh barcode tự động tăng (Mỗi lượt chỉ định là một barcode duy nhất)')
WHERE KEY = 'LIS.LIS_BARCODE.GENERATE_BARCODE.OPTION';


COMMIT;