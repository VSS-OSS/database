UPDATE HIS_CONFIG
SET DESCRIPTION = 
'Các tùy chọn sinh số ra viện.' || CHR(13) || CHR(10) ||
'- 1: Số ra viện có dạng XXXXXX/YY, trong đó X là số tự tăng, Y là 2 số cuối của năm' || CHR(13) || CHR(10) ||
'- 2: Số ra viện có dạng TT/XXXXXX/YY, trong đó, T là mã diện điều trị X là số tự tăng, Y là 2 số cuối của năm' || CHR(13) || CHR(10) ||
'- 3: Số ra viện có dạng YYTTKKDDXXXXXX (Chỉ áp dụng với diện điều trị khác khám). Trong đó, Y là 2 số cuối của năm, T là mã Khoa kết thúc, K là tiền tố sinh số ra viện(diện điều trị), D là tiền tố sinh số ra viện(loại ra viện), X là số tự tăng' || CHR(13) || CHR(10) ||
'- 4: Số ra viện có dạng XXXXXX/KK/YY. Trong đó, X là số tự tăng, K là mã khoa kết thúc, Y là 2 số cuối của năm' || CHR(13) || CHR(10) ||
'- 5: Số ra viện sinh theo định dạng' || CHR(13) || CHR(10) ||
'       Nếu là bệnh nhân CAPD thì sẽ theo định dạng TTTTT/KK/DD/CAPD/YY' || CHR(13) || CHR(10) ||
'       Ngược lại thì sẽ theo định dạng TTTTT/KK/DD/YY' || CHR(13) || CHR(10) ||
'       (trong đó, TTTTT: số thứ tự tự tăng, KK: mã khoa kết thúc, DD: mã diện điều trị, CAPD là bệnh nhân điều trị lọc máu màng bụng, YY: 2 chữ số cuối của năm.)' || CHR(13) || CHR(10) ||
'- 6: Số ra viện có dạng YYTTKKDDXXXXXX. Trong đó, Y là 2 số cuối của năm, T là mã Khoa kết thúc, K là tiền tố sinh số ra viện(diện điều trị), D là tiền tố sinh số ra viện(loại ra viện), X là số tự tăng'
WHERE KEY = 'MOS.HIS_TREATMENT.END_CODE_OPTION';
COMMIT;