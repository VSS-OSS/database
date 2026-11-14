INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.PAY_BEFORE_FINISH_OPTION', NULL,
'Thanh toán viện phí trước khi kết thúc điều trị (bệnh nhân nội trú)' || CHR(13) || CHR(10) ||
'- 1: Bật ở mức CHẶN. Màn Viện phí hiện ô lọc trạng thái duyệt đủ điều kiện ra viện; chặn kết thúc điều trị khi hồ sơ còn nợ (ngưỡng 0 đồng, chỉ áp hồ sơ nội trú đã từng duyệt đủ điều kiện ra viện hoặc đã từng phát sinh hóa đơn thu VIỆN PHÍ); chặn kê thêm cho hồ sơ đã có hóa đơn còn hiệu lực; chặn hủy dịch vụ đã nằm trong hóa đơn còn hiệu lực' || CHR(13) || CHR(10) ||
'- 2: Bật ở mức CẢNH BÁO. Giống giá trị 1, nhưng việc kết thúc điều trị khi còn nợ và việc kê thêm cho hồ sơ đã có hóa đơn chỉ hiện cảnh báo có xác nhận, người dùng đồng ý thì vẫn làm được. Việc chặn hủy dịch vụ đã lên hóa đơn vẫn giữ nguyên là chặn ở cả hai mức' || CHR(13) || CHR(10) ||
'- Khác 1 và 2 hoặc không khai báo: Tắt, hệ thống chạy như hiện tại' || CHR(13) || CHR(10) ||
'Lưu ý: việc ghi nhật ký duyệt / bỏ duyệt chạy cho mọi viện, KHÔNG phụ thuộc khóa này; tra cứu tại màn Nhật ký tác động' || CHR(13) || CHR(10) ||
'Lưu ý: viện bật khóa này phải để TRỐNG khóa MOS.HIS_BILL.BHYT.MUST_FINISH_TREATMENT_BEFORE_BILLING' || CHR(13) || CHR(10) ||
'Lưu ý: khai xong phải nạp lại cấu hình MOS thì khóa mới có hiệu lực', '01497',
'HIS.Desktop.Plugins.Transaction,HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.BedHistory,HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.PAY_BEFORE_FINISH_OPTION');


