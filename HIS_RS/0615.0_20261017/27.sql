INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescription.IsShowSpeedInCabinetPres', '0',
'Màn Kê đơn tủ trực (Xuất thuốc tủ trực, cả nội trú và phòng khám): hiện ô "Tốc độ truyền" và cột "Tốc độ(giọt/phút)" như màn Dự trù thuốc (Điều trị), và lưu tốc độ truyền theo từng dòng thuốc của đơn tủ trực.' || CHR(13) || CHR(10) ||
'Không ảnh hưởng màn Kê đơn phòng khám và màn Dự trù thuốc (Điều trị). Đổi giá trị xong cần nạp lại cấu hình ở máy trạm (đăng nhập lại hoặc cập nhật cache).' || CHR(13) || CHR(10) ||
'1 = bật; khác 1 hoặc để trống = tắt (mặc định)',
'01477',
'HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.IsShowSpeedInCabinetPres');
COMMIT;