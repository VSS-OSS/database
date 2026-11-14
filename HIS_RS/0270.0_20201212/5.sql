INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.DESKTOP.HIS_TREATMENT.UNLOCK_FEE_OPTION','0','Tùy chọn chặn hủy duyệt khóa viện phí.'|| CHR(13) || CHR(10) ||
'1 - Chặn và chỉ cho phép người duyệt hoặc người được phép hủy duyệt thực hiện hủy duyệt khóa viện phí.'|| CHR(13) || CHR(10) ||
'0 - Không chặn.'|| CHR(13) || CHR(10) ||
'Mặc định 0.'
,'HIS.Desktop.Plugins.Transaction');

commit;