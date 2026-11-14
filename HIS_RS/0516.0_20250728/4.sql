UPDATE HIS_CONFIG SET DESCRIPTION = 
'Các tùy chọn sinh số ra viện.' || CHR(13) || CHR(10) ||
'- 1: Số ra viện có dạng XXXXXX/YY, trong đó X là số tự tăng, Y là 2 số cuối của năm.' || CHR(13) || CHR(10) ||
'- 2: Số ra viện có dạng TT/XXXXXX/YY, trong đó, T là mã diện điều trị X là số tự tăng, Y là 2 số cuối của năm.' || CHR(13) || CHR(10) ||
'- 3: Số ra viện có dạng YYTTKKDDXXXXXX. Trong đó, T là mã Khoa kết thúc X là số tự tăng, Y là 2 số cuối của năm, K là tiền tố sinh số ra viện(diện điều trị), D là tiền tố sinh số ra viện(loại ra viện),X là số tự tăng' || CHR(13) || CHR(10) ||
'- 4: Số ra viện có dạng XXXXXX/KK/YY. Trong đó, X là số tự tăng, K là mã khoa kết thúc, Y là 2 số cuối của năm'
WHERE KEY = 'MOS.HIS_TREATMENT.END_CODE_OPTION';

COMMIT;