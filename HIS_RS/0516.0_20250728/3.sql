UPDATE HIS_CONFIG SET DESCRIPTION = 
'Cấu hình định dạng sinh mã lưu trữ:' || CHR(13) || CHR(10) ||
'1: Mã lưu trữ có dạng: XXXXXX/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - X: số tự tăng;' || CHR(13) || CHR(10) ||
'   - Y: 2 chữ số cuối của năm.' || CHR(13) || CHR(10) ||
'   Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'2: Mã lưu trữ có dạng: PYYXXXXXX. Trong đó:' || CHR(13) || CHR(10) ||
'   - P: mã đối tượng bệnh nhân;' || CHR(13) || CHR(10) ||
'   - Y: 2 chữ số cuối của năm;' || CHR(13) || CHR(10) ||
'   - X: số tự tăng.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'3: Mã lưu trữ có dạng: KKKKKTTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã khoa kết thúc điều trị (tối đa 5 kí tự);' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'4: Mã lưu trữ có dạng: KKKKKTTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'5: Mã lưu trữ có dạng: KKKKK/TTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) ||
'   Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'6: Mã lưu trữ có dạng: KKKKKYY-TTTT. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTT: thứ tự lưu trữ.' || CHR(13) || CHR(10) ||
'   Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'7: Mã lưu trữ có dạng: KKKKK/TTTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTTTT: thứ tự lưu trữ (6 ký tự);' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) ||
'   Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'8: Mã lưu trữ có dạng: TTTTT/KKKKK/TM/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - KKKKK: mã khoa kết thúc điều trị;' || CHR(13) || CHR(10) ||
'   - TM: là định dạng tháng lưu trữ (T + MM);' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.'|| CHR(13) || CHR(10) ||
'9: Mã lưu trữ có dạng KK/TTTTT/YY. trong đó' || CHR(13) || CHR(10) ||
'   - KK: Mã khoa' || CHR(13) || CHR(10) ||
'   - TTTT: Thứ tự lưu trữ của hồ sơ đó. Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục).' || CHR(13) || CHR(10) ||
'   - YY: Năm lưu trữ.'
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION';

COMMIT;