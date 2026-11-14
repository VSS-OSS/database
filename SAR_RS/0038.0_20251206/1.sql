INSERT INTO SAR_PRINT_TYPE (PRINT_TYPE_CODE, PRINT_TYPE_NAME, FILE_PATTERN)
select 'Mps000504','Bảng kê chi phí theo điều kiện lọc','Mps000504_' from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000504');
commit;