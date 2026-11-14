--chạy tay: sửa lại thông tin tên tỉnh cho sda


--chạy bằng user sda_rs
update sda_province set province_name = 'Hòa Bình' where province_name = 'Hoà Bình';
update sda_province set province_name = 'Khánh Hòa' where province_name = 'Khánh Hoà';
update sda_province set province_name = 'Thanh Hóa' where province_name = 'Thanh Hoá';

--cập nhật cho his_patient
update his_patient set province_name = 'Hòa Bình' where province_name = 'Hoà Bình';
update his_patient set province_name = 'Khánh Hòa' where province_name = 'Khánh Hoà';
update his_patient set province_name = 'Thanh Hóa' where province_name = 'Thanh Hoá';

update his_patient set ht_province_name = 'Hòa Bình' where ht_province_name = 'Hoà Bình';
update his_patient set ht_province_name = 'Khánh Hòa' where ht_province_name = 'Khánh Hoà';
update his_patient set ht_province_name = 'Thanh Hóa' where ht_province_name = 'Thanh Hoá';

update his_patient set born_province_name = 'Hòa Bình' where born_province_name = 'Hoà Bình';
update his_patient set born_province_name = 'Khánh Hòa' where born_province_name = 'Khánh Hoà';
update his_patient set born_province_name = 'Thanh Hóa' where born_province_name = 'Thanh Hoá';

--không viết tiếp vào script này nữa