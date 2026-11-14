INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.LIS.CHECK_FEE_WHEN_SPECIMEN','',
'Cấu hình kiểm tra thông tin viện phí tương ứng với dịch vụ khi tiếp nhận lấy mẫu xét nghiệm. Áp dụng đối với kịch bản LIS tích hợp sử dụng api “cập nhật trạng thái khi tiếp nhận lấy mẫu”' || CHR(13) || CHR(10) ||
'- 1: Kiểm tra'|| CHR(13) || CHR(10) ||
'- Khác 1: Không kiểm tra.', '01047', null
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.LIS.CHECK_FEE_WHEN_SPECIMEN');

COMMIT;