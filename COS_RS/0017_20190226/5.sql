--chạy tay: sửa lại thông tin tên tỉnh cho sda


--chạy bằng user sda_rs
update sda_province set province_name = 'Hòa Bình' where province_name = 'Hoà Bình';
update sda_province set province_name = 'Khánh Hòa' where province_name = 'Khánh Hoà';
update sda_province set province_name = 'Thanh Hóa' where province_name = 'Thanh Hoá';

--cập nhật cho cos_people
update cos_people set province_name = 'Hòa Bình' where province_name = 'Hoà Bình';
update cos_people set province_name = 'Khánh Hòa' where province_name = 'Khánh Hoà';
update cos_people set province_name = 'Thanh Hóa' where province_name = 'Thanh Hoá';

--cập nhật luôn cho hid_person (hid_rs)
update hid_person set province_name = 'Hòa Bình' where province_name = 'Hoà Bình';
update hid_person set province_name = 'Khánh Hòa' where province_name = 'Khánh Hoà';
update hid_person set province_name = 'Thanh Hóa' where province_name = 'Thanh Hoá';

update hid_person set ht_province_name = 'Hòa Bình' where ht_province_name = 'Hoà Bình';
update hid_person set ht_province_name = 'Khánh Hòa' where ht_province_name = 'Khánh Hoà';
update hid_person set ht_province_name = 'Thanh Hóa' where ht_province_name = 'Thanh Hoá';

update hid_person set born_province_name = 'Hòa Bình' where born_province_name = 'Hoà Bình';
update hid_person set born_province_name = 'Khánh Hòa' where born_province_name = 'Khánh Hoà';
update hid_person set born_province_name = 'Thanh Hóa' where born_province_name = 'Thanh Hoá';