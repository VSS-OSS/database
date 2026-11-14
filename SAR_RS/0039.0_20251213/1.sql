INSERT INTO SAR_PRINT_TYPE (PRINT_TYPE_CODE, PRINT_TYPE_NAME, FILE_PATTERN)
select 'Mps000505','In gộp biên bản kiểm nhập từ nhà cung cấp','InGopBienBanKiemNhapTuNCC' from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000505');
commit;