UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hinh tách phiếu tổng hợp suất ăn theo loại'|| CHR(13) || CHR(10) ||
'1: Tự động tách theo ngày y lệnh'|| CHR(13) || CHR(10) ||
'2: Tự động tách theo bữa'|| CHR(13) || CHR(10) ||
'3: Tự động tách theo ngày y lệnh và bữa.'|| CHR(13) || CHR(10) ||
'Khác: Không tách phiếu.', KEY = 'MOS.HIS_RATION_SUM.SPLIT_TYPE_OPTION' 
WHERE KEY = 'MOS.HIS_RATION_SUM.AUTO_SPLIT_BY_INTRUCTION_DATE';