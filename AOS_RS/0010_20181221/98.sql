--chạy script này khi release

--chạy bằng account sys
--gán quyền đọc bảng cos_people cho aos_rs
grant select on cos_rs.cos_people to aos_rs;

--sau đó thực hiện câu lệnh này
update aos_account a set a.is_has_not_day_dob = 1 where exists (select 1 from cos_rs.cos_people b where b.people_code = a.people_code and b.is_has_not_day_dob = 1);

--chạy bằng account sys
--thu hồi quyền đọc bảng cos_people từ aos_rs
revoke select on cos_rs.cos_people from aos_rs;