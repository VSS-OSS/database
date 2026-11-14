INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ServiceReqList.PrintTypeCodeChiDinhTongHop', '',
'Chọn mẫu in cho nút "In phiếu chỉ định TH" tại màn hình Danh sách y lệnh.' || CHR(13) || CHR(10) ||
'Dùng cho viện muốn in mẫu chỉ định tổng hợp riêng thay cho mẫu chuẩn Mps000037.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Giá trị: Mps190001 = In mẫu "Phiếu chỉ định tổng hợp" (Mps190001).' || CHR(13) || CHR(10) ||
'Không khai báo hoặc để trống = In mẫu tổng hợp chuẩn Mps000037 như hiện tại.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Lưu ý:' || CHR(13) || CHR(10) ||
'- Mẫu Mps190001 in được y lệnh của NHIỀU hồ sơ điều trị nên bỏ điều kiện kiểm tra các y lệnh phải cùng một hồ sơ.' || CHR(13) || CHR(10) ||
'- Điều kiện chặn y lệnh là đơn thuốc vẫn giữ nguyên với mọi giá trị cấu hình.',
'01395',
'HIS.Desktop.Plugins.ServiceReqList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ServiceReqList.PrintTypeCodeChiDinhTongHop');