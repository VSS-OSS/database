-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/7.sql (r13191, dieplv1, Dec 05)
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.KDL_LAOCAI.CONNECTION_INFO', NULL,
'Thông tin kết nối Kho dữ liệu dùng chung tỉnh Lào Cai để gửi dữ liệu khám bệnh, chữa bệnh (XML8)' || CHR(13) || CHR(10) ||
'- Định dạng: ClientID;ClientSecret|MaCoSo;IdNguonDuLieu;ApiKey|MaCoSo;IdNguonDuLieu;ApiKey...' || CHR(13) || CHR(10) ||
'- Cụm đầu là mã truy cập LGSP (dùng chung). Mỗi cơ sở một cụm, chép nguyên văn từ dòng của chính cơ sở đó trong tệp khóa Sở Y tế cấp' || CHR(13) || CHR(10) ||
'- Không chép cụm của cơ sở khác rồi chỉ đổi mã cơ sở: khóa của cơ sở nào chỉ gửi được hồ sơ của cơ sở đó' || CHR(13) || CHR(10) ||
'- Bỏ trống: ẩn nút "Gửi Kho DL Lào Cai" ở màn Xuất XML 130',
'01515',
'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.KDL_LAOCAI.CONNECTION_INFO');
COMMIT;
