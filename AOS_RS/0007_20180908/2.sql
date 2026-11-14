--CAP NHAT LAI MA LOAI TAI KHOAN
--Trước khi chạy lệnh dưới đây, kiểm tra xem 2 loại tài khoản có id 3 & 4 có đúng là MB và Xuyên Á không. Đúng thì mới thực hiện không thì báo khoakn

UPDATE AOS_ACCOUNT_TYPE SET ACCOUNT_TYPE_CODE = '00004' WHERE ID = 4; --Xuyen A
UPDATE AOS_ACCOUNT_TYPE SET ACCOUNT_TYPE_CODE = '00003' WHERE ID = 3; --MBBank
UPDATE AOS_ACCOUNT_TYPE SET BANK_CODE = 'MB' WHERE ID = 3;

--Khai báo trên THE_BRANCH tổ chức "Bệnh viện Xuyên Á". Sau đó lấy mã BRANCH_CODE để cập nhật câu lệnh dưới cho loại tài khoản Xuyên Á
UPDATE AOS_ACCOUNT_TYPE SET OWNER_BRANCH_CODE = '...' WHERE ID = 4;