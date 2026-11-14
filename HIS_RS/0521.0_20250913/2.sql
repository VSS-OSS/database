UPDATE HIS_CONFIG SET DESCRIPTION = 
'Lựa chọn định dạng số vào viện.'|| CHR(13) || CHR(10) ||
'- 1: Sinh theo định dạng TTTTT/YY (trong đó, TTTTT: số thứ tự tự tăng. YY: 2 chữ số cuối của năm).' || CHR(13) || CHR(10) ||
'- 2: Sinh theo định dạng TTTTT/KK/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, KK: mã khoa mà BN nhập vào, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm.' || CHR(13) || CHR(10) ||
'- 3: Sinh theo định dạng TTTTT/KK/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, KK: mã BHYT của khoa mà BN nhập vào, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm.' || CHR(13) || CHR(10) ||
'- 4: Sinh theo định dạng TTTTT/DD/YY (trong đó, TTTTT: số thứ tự tự tăng, DD: mã diện điều trị yêu cầu BN nhập viện, YY: 2 chữ số cuối của năm.(số thứ tự có thể tăng từ vị trí bất kỳ không phụ thuộc vào cấu hình MOS.HIS_TREATMENT.IN_CODE_GENERATE_TYPE_OPTION)'|| CHR(13) || CHR(10) || 
'- 5: Sinh theo định dạng '|| CHR(13) || CHR(10) ||
'    Nếu là bệnh nhân CAPD thì sẽ theo định dạng TTTTT/KK/DD/CAPD/YY'|| CHR(13) || CHR(10) ||
'    Ngược lại thì sẽ theo định dạng TTTTT/KK/DD/YY'|| CHR(13) || CHR(10) ||
'   (trong đó, TTTTT: số thứ tự tự tăng, , KK: mã khoa mà BN nhập vào, DD: mã diện điều trị yêu cầu BN nhập viện, CAPD là bệnh nhân điều trị lọc máu màng bụng, YY: 2 chữ số cuối của năm.(số thứ tự có thể tăng từ vị trí bất kỳ không phụ thuộc vào cấu hình MOS.HIS_TREATMENT.IN_CODE_GENERATE_TYPE_OPTION)'
WHERE KEY = 'MOS.HIS_TREATMENT.IN_CODE_FORMAT_OPTION';
COMMIT;


UPDATE HIS_CONFIG SET DESCRIPTION = 
'Các tùy chọn sinh số ra viện.'|| CHR(13) || CHR(10) ||
'- 1: Số ra viện có dạng XXXXXX/YY, trong đó X là số tự tăng, Y là 2 số cuối của năm.' || CHR(13) || CHR(10) ||
'- 2: Số ra viện có dạng TT/XXXXXX/YY, trong đó, T là mã diện điều trị X là số tự tăng, Y là 2 số cuối của năm.' || CHR(13) || CHR(10) ||
'- 3: Số ra viện có dạng YYTTKKDDXXXXXX. Trong đó, T là mã Khoa kết thúc X là số tự tăng, Y là 2 số cuối của năm, K là tiền tố sinh số ra viện(diện điều trị), D là tiền tố sinh số ra viện(loại ra viện),X là số tự tăng' || CHR(13) || CHR(10) ||
'- 4: Số ra viện có dạng XXXXXX/KK/YY. Trong đó, X là số tự tăng, K là mã khoa kết thúc, Y là 2 số cuối của năm'|| CHR(13) || CHR(10) || 
'- 5: Số ra viện sinh theo định dạng'|| CHR(13) || CHR(10) ||
'    Nếu là bệnh nhân CAPD thì sẽ theo định dạng TTTTT/KK/DD/CAPD/YY'|| CHR(13) || CHR(10) ||
'    Ngược lại thì sẽ theo định dạng TTTTT/KK/DD/YY'|| CHR(13) || CHR(10) ||
'   (trong đó, TTTTT: số thứ tự tự tăng, KK: mã khoa kết thúc, DD: mã diện điều trị, CAPD là bệnh nhân điều trị lọc máu màng bụng, YY: 2 chữ số cuối của năm.)'
WHERE KEY = 'MOS.HIS_TREATMENT.END_CODE_OPTION';
COMMIT;



UPDATE HIS_CONFIG
SET DESCRIPTION =
'Cấu hình định dạng sinh mã lưu trữ:' || CHR(13) || CHR(10) ||
'1: Mã lưu trữ có dạng: XXXXXX/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - X: số tự tăng;' || CHR(13) || CHR(10) ||
'   - Y: 2 chữ số cuối của năm.' || CHR(13) || CHR(10) ||
'   Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'2: Mã lưu trữ có dạng: PYYXXXXXX. Trong đó:' || CHR(13) || CHR(10) ||
'   - P: mã đối tượng bệnh nhân;' || CHR(13) || CHR(10) ||
'   - Y: 2 chữ số cuối của năm;' || CHR(13) || CHR(10) ||
'   - X: số tự tăng.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'3: Mã lưu trữ có dạng: KKKKKTTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã khoa kết thúc điều trị (tối đa 5 kí tự);' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'4: Mã lưu trữ có dạng: KKKKKTTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'5: Mã lưu trữ có dạng: KKKKK/TTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) ||
'   Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'6: Mã lưu trữ có dạng: KKKKKYY-TTTT. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTT: thứ tự lưu trữ.' || CHR(13) || CHR(10) ||
'   Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'7: Mã lưu trữ có dạng: KKKKK/TTTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KKKKK: mã kho lưu trữ;' || CHR(13) || CHR(10) ||
'   - TTTTTT: thứ tự lưu trữ (6 ký tự);' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) ||
'   Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'8: Mã lưu trữ có dạng: TTTTT/KKKKK/TM/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ;' || CHR(13) || CHR(10) ||
'   - KKKKK: mã khoa kết thúc điều trị;' || CHR(13) || CHR(10) ||
'   - TM: là định dạng tháng lưu trữ (T + MM);' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'9: Mã lưu trữ có dạng: KK/TTTTT/YY. Trong đó:' || CHR(13) || CHR(10) ||
'   - KK: mã khoa;' || CHR(13) || CHR(10) ||
'   - TTTTT: thứ tự lưu trữ của hồ sơ đó. Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục);' || CHR(13) || CHR(10) ||
'   - YY: năm lưu trữ.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'10: Mã lưu trữ có dạng:' || CHR(13) || CHR(10) ||
'   - Nếu là bệnh nhân CAPD thì sẽ theo định dạng TTTTT/KK/DD/CAPD/YY;' || CHR(13) || CHR(10) ||
'   - Ngược lại thì sẽ theo định dạng TTTTT/KK/DD/YY;' || CHR(13) || CHR(10) ||
'   Trong đó:' || CHR(13) || CHR(10) ||
'   + TTTTT: thứ tự lưu trữ của hồ sơ đó. Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục);' || CHR(13) || CHR(10) ||
'   + KK: mã khoa kết thúc;' || CHR(13) || CHR(10) ||
'   + DD: mã diện điều trị;' || CHR(13) || CHR(10) ||
'   + CAPD: bệnh nhân điều trị lọc máu màng bụng;' || CHR(13) || CHR(10) ||
'   + YY: 2 chữ số cuối của năm.'
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION';

COMMIT;