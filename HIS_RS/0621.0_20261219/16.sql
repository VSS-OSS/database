INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.SYT_KDL.CONNECTION_INFO', NULL,
'Thông tin kết nối Kho dữ liệu ngành Y tế (Sở Y tế) để gửi Giấy chứng sinh mẫu 01 và Giấy báo tử' || CHR(13) || CHR(10) ||
'- Định dạng: MaCSKCB;Tài khoản;Mật khẩu;Địa chỉ (VD: 22001;taikhoan;matkhau;https://demo.bdasc.com)' || CHR(13) || CHR(10) ||
'- Nhiều cơ sở thì cách nhau bằng dấu |. MaCSKCB là mã KCB BHYT của chi nhánh' || CHR(13) || CHR(10) ||
'- Bỏ trống: ẩn nút "Gửi Kho DL SYT" ở màn Danh sách trẻ sơ sinh, Danh sách tử vong',
'01499','HIS.Desktop.Plugins.InfantInformationList,HIS.Desktop.Plugins.DeathInformationList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.SYT_KDL.CONNECTION_INFO');