WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ExportXml.TenBenhOption', '1', 'Tùy chọn lấy dữ liệu "ten_benh" từ chẩn đoán ra viện. 1: Lấy từ chẩn đoán ra viện. 2: Lấy từ chẩn đoán (chính và phụ) của các y lệnh và chẩn đoán ra viện', 'HIS.Desktop.Plugins.ExportXmlQD4210,HIS.Desktop.Plugins.ExportXml')