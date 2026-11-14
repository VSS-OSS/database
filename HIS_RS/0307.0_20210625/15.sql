UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình loại ký sử dụng USB token hay sử dụng server HSM: '  || CHR(13) || CHR(10) ||
'Đặt 1 là sử dụng USB token ký.' || CHR(13) || CHR(10) ||
'Đặt 2 là sử dụng HSM server để ký.'
WHERE KEY = 'HIS.Desktop.Plugins.Library.EmrGenerate.SignType';
COMMIT;