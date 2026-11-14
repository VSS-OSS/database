INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_TREATMENT.UPDATE_INFO_OPTION','1','Có cho phép sửa thông tin hồ sơ điều trị khi đã kết thúc điều trị không '  || CHR(13) || CHR(10) ||
'1 - Có '  || CHR(13) || CHR(10) ||
'Khác 1 - Không','HIS.Desktop.Plugins.TreatmentIcdEdit');

commit;