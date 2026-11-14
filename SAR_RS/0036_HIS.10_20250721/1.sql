INSERT INTO SAR_PRINT_TYPE (PRINT_TYPE_CODE, PRINT_TYPE_NAME, FILE_PATTERN)
select 'Mps000503','Biểu mẫu khác dịch vụ cận lâm sàng','Mps000503_' from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000503');
commit;