INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.XmlPrecheck', '',
'Màn Kết thúc điều trị: kiểm tra lỗi XML sơ bộ với hệ thống soát lỗi (MDInsight) cho hồ sơ đã Lưu tạm, chưa khóa viện phí. Thêm nút mũi tên cạnh nút Lưu tạm, mở lệnh Kiểm tra lỗi XML (sơ bộ) — phần mềm tự quyết gửi mới hay chỉ tra lại. Kết quả chỉ là sơ bộ, kiểm lại tại màn Xuất XML 130 sau khi khóa viện phí.' || CHR(13) || CHR(10) ||
'Chỉ có tác dụng khi HIS.MDINSIGHT.CONNECTION_INFO đã khai đủ và HIS.Desktop.Plugins.TreatmentFinish.SaveTemp = 1.' || CHR(13) || CHR(10) ||
'1 = bật; khác 1 hoặc để trống = tắt (mặc định)', '01469', 'HIS.Desktop.Plugins.TreatmentFinish'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.XmlPrecheck');
COMMIT;