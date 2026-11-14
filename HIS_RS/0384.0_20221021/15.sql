INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links,CONFIG_CODE) 
VALUES ('MOS.HIS_TREATMENT.DONOT_CLEAR_OUT_TIME_WHEN_REOPENING','',
'Tùy chọn cho phép không xóa thông tin thời gian ra viện khi mở lại hồ sơ điều trị'|| CHR(13) || CHR(10) ||
'- 1: Không xóa thông tin thời gian ra viện khi mở lại hồ sơ điều trị' || CHR(13) || CHR(10) ||
'- Khác 1: Có xóa thông tin thời gian ra viện khi mở lại hồ sơ điều trị',
'HIS.Desktop.Plugins.RegisterV2',1005);
