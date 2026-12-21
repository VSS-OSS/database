-- Dong bo tu SVN Database HIS_RS/0619.0_20261121/7.sql (r13176, dieplv1, Nov 21)
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SERVICE_REQ.AUTO_FINISH_TEST_SERVICE_REQ_IGNORING_NO_EXECUTE',
       '',
       '0',
       '1: Y lệnh xét nghiệm có dịch vụ "Không thực hiện" - dịch vụ này không tính vào điều kiện đủ kết quả khi nhận kết quả từ LIS; khi tích "Không thực hiện" (màn Kết nối xét nghiệm, Bảng kê) mà các dịch vụ còn lại đã có kết quả thì tự chuyển y lệnh sang Hoàn thành. Khác 1: như cũ.',
       '01513',
       '',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.AUTO_FINISH_TEST_SERVICE_REQ_IGNORING_NO_EXECUTE');
COMMIT;
