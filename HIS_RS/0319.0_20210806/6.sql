update his_config set description = 'Tùy chọn chặn hủy duyệt khóa viện phí.' || CHR(13) || CHR(10) ||
'0 - Không chặn.' || CHR(13) || CHR(10) ||
'1 - Chặn và chỉ cho phép người duyệt hoặc người được phép hủy duyệt thực hiện hủy duyệt khóa viện phí.' || CHR(13) || CHR(10) ||
'2 - Chặn và chỉ cho phép người được phép hủy duyệt thực hiện hủy duyệt khóa viện phí.' || CHR(13) || CHR(10) ||
'Mặc định 0.' where key = 'HIS.DESKTOP.HIS_TREATMENT.UNLOCK_FEE_OPTION';