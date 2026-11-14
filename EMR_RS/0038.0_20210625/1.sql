INSERT INTO EMR_CONFIG (DESCRIPTION,DEFAULT_VALUE,KEY)
VALUES('Cấu hình loại ký sử dụng USB token hay sử dụng server HSM: '  || CHR(13) || CHR(10) ||
'Đặt 1 là sử dụng USB token ký.' || CHR(13) || CHR(10) ||
'Đặt 2 là sử dụng HSM server để ký.' || CHR(13) || CHR(10) ||
'Đặt 3 để sử dụng đồng thời HSM và USB token, mặc định sẽ ký theo USB token. (Viện nào đang ký USB token muốn ký đồng thời HSM thì chuyển sang option 3)' || CHR(13) || CHR(10) ||
'Đặt 4 để sử dụng đồng thời HSM và USB token, mặc định sẽ ký theo HSM. (Viện nào đang ký HSM muốn ký đồng thời USB token thì chuyển sang option 4)',
'1',
'HIS.Desktop.Plugins.Library.EmrGenerate.SignType');
COMMIT;