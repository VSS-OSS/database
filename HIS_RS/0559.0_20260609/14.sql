INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TRANSACTION.MULTI_PAYFORM', '',
'Bật chế độ gộp kết quả KCB theo nhóm dịch vụ trong Lịch sử điều trị.'|| CHR(13) || CHR(10) ||
'- 1 : Hiển thị cho chọn danh sách hình thức thanh toán ' || CHR(13) || CHR(10) ||
'- Khác 1 : Hiển thị chỉ cho chọn 1 hình thức thanh toán ', '01305',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRANSACTION.MULTI_PAYFORM');
COMMIT;