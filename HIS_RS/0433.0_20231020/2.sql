UPDATE HIS_CONFIG SET DESCRIPTION = 'Bổ sung thông tin dịch cls, thủ thuật của yêu cầu khám khi in Mps000118, Mps000234.'|| CHR(13) || CHR(10) ||
'1 - Có lấy.'|| CHR(13) || CHR(10) ||
'0 - Không lấy.'
WHERE KEY = 'HIS.DESKTOP.PRINT_PRESCRIPTION.TAKE_INFO_TT_CLS';