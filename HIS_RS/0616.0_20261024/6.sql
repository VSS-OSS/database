INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescription.MedicineAgeLimitOption', '0',
'Tùy chọn xử lý khi kê thuốc cho bệnh nhân ngoài khoảng "Tuổi từ - Tuổi đến" cấu hình ở Danh sách loại thuốc.' || CHR(13) || CHR(10) ||
'1 = Cảnh báo: hiện hộp thoại xác nhận, cho phép tiếp tục kê. 0 hoặc để trống = Chặn: không cho kê (mặc định, như hiện nay).' || CHR(13) || CHR(10) ||
'Áp dụng cho các màn kê đơn: Kê đơn phòng khám / Dự trù thuốc (Điều trị) / Xuất thuốc tủ trực, Kê đơn cận lâm sàng, Đơn nội trú (Chạy thận), Kê đơn y học cổ truyền.' || CHR(13) || CHR(10) ||
'Đổi giá trị xong cần nạp lại cấu hình ở máy trạm (đăng nhập lại hoặc cập nhật cache).',
(SELECT LPAD(NVL(MAX(TO_NUMBER(CONFIG_CODE)), 0) + 1, 5, '0')
   FROM HIS_CONFIG
  WHERE REGEXP_LIKE(CONFIG_CODE, '^[0-9]+$')),
'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionCLS,HIS.Desktop.Plugins.AssignPrescriptionKidney,HIS.Desktop.Plugins.AssignPrescriptionYHCT'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.MedicineAgeLimitOption');
COMMIT;