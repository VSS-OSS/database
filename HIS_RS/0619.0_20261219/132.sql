-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/2.sql (r13191, dieplv1, Dec 05)
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.CreateTransReqQR.AllowSelectServiceFromAssignService', '',
'Cho phép chọn dịch vụ cần thu khi tạo mã QR thanh toán từ màn Chỉ định dịch vụ.' || CHR(13) || CHR(10) ||
'1: Mở màn Tạo QR từ màn Chỉ định dịch vụ thì hiện mọi dịch vụ chưa thu nhưng chỉ tích sẵn dịch vụ của lần lưu gần nhất, cho tích/bỏ tích, không tự tạo QR; người dùng bấm Tạo mới sinh mã. Phiếu chỉ định in sau khi tạo QR dùng đúng mã QR vừa tạo.' || CHR(13) || CHR(10) ||
'Khác 1 (mặc định): giữ nguyên như hiện nay (tích hết, không cho bỏ tích, tự tạo QR khi mở).', '01514', 'HIS.Desktop.Plugins.CreateTransReqQR,HIS.Desktop.Plugins.AssignService'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.CreateTransReqQR.AllowSelectServiceFromAssignService');
