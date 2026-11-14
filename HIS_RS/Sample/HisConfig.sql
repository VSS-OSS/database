INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.IsUsingSingleSession', '0', 
'Thiết lập chỉ cho phép một tài khoản chỉ có một phiên làm việc tại cùng một thời điểm. Nếu một người đăng nhập vào phần mềm thì các phiên làm việc của cùng tài khoản đó (có thể trên cùng máy hoặc ở các máy tính khác) sẽ bị hết hiệu lực'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng' || CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng', '01000',  'HIS.Desktop.Plugins.AssignService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.IsUsingSingleSession');