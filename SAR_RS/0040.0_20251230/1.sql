INSERT INTO SAR_PRINT_TYPE (PRINT_TYPE_CODE, PRINT_TYPE_NAME, FILE_PATTERN)
select 'Mps000506','Kết quả khám khúc xạ','KetQuaKhamKhucXa' from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000506');
commit;