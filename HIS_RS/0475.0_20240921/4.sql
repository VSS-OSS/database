INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'His.Desktop.Plugins.AssignPrescriptionPK.CheckSoNgay', '', 
'Cấu hình kiểm tra Số ngày được nhập có thỏa mãn công thức Số ngày * (Sáng + Trưa + Chiều + Tối) = Số lượng khi nhấn Bổ sung tại giao diện Kê đơn thuốc phòng khám'
|| CHR(13) || CHR(10) || ' - 1:Kiểm tra và cảnh báo'
|| CHR(13) || CHR(10) || ' - Khác 1: Không kiểm tra',
'01124',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'His.Desktop.Plugins.AssignPrescriptionPK.CheckSoNgay');
COMMIT;