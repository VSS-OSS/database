Insert into SAR_PRINT_TYPE (PRINT_TYPE_CODE,FILE_PATTERN,PRINT_TYPE_NAME) 
select 'Mps000273',' Mps000273_PhieuTongHopSuatAn','Phiếu tổng hợp suất ăn' from DUAL where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000273');

COMMIT;