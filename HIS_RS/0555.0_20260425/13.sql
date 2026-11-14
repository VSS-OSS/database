INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.TREATMENT.USE_OUTPATIENT_STORE_CODE_BY_PROGRAM', '',
'1: Lần kết thúc điều trị ngoại trú theo chương trình đầu tiên sẽ được cấp số lưu trữ mới. Các lần kết thúc điều trị ngoại trú theo chương trình tiếp theo sẽ sử dụng lại số lưu trữ đó nếu bệnh án chưa đóng (chưa lưu kho), không tạo mới, bất kể năm. Nếu bệnh án đã đóng hoặc bệnh nhân không thuộc chương trình → cấp số lưu trữ mới.'|| CHR(13) || CHR(10) ||
'khác 1: Mỗi lần kết thúc điều trị ngoại trú sinh số lưu trữ theo cấu hình hiện có (theo năm/ngày reset).', '01284',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.TREATMENT.USE_OUTPATIENT_STORE_CODE_BY_PROGRAM');
COMMIT;