INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Bordereau.OnlyAllowPrintingIfTreatmentIsFinished','','Cấu hình cho phép in bảng kê: '  || CHR(13) || CHR(10) ||
'- 1: Chỉ cho phép in trong trường hợp BN đã kết thúc điều trị và hồ sơ được mở từ khoa mà BN đang ở. '  || CHR(13) || CHR(10) ||
'- Khác 1: Cho phép in bảng kê','HIS.Desktop.Plugins.Bordereau');


INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION, module_links) VALUES ('MOS.HIS_TREATMENT.GENERATE_END_CODE_IN_CASE_OF_TEMP_FINISHING','0','Cho phép sinh số ra viện trong trường hợp "Lưu tạm" khi kết thúc điều trị hay không'  || CHR(13) || CHR(10) ||
'- 1: Cho phép'  || CHR(13) || CHR(10) ||
'- Khác 1: Không cho phép','HIS.Desktop.Plugins.TreatmentFinish');

commit;
