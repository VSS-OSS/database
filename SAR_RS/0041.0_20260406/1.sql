INSERT INTO SAR_PRINT_TYPE (PRINT_TYPE_CODE, PRINT_TYPE_NAME, FILE_PATTERN)
select 'Mps000507','Phiếu khám sức khỏe cán bộ','PhieuKhamSucKhoeCanBo' from dual where not exists (select 1 from SAR_PRINT_TYPE where PRINT_TYPE_CODE = 'Mps000507');
commit;