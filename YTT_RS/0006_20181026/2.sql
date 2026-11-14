--Copy dữ liệu chủ tài khoản cho các bảng giao dịch

--Chạy bằng account SYS
grant select on COS_RS.COS_PEOPLE to ytt_RS;
grant select on COS_RS.COS_GENDER to ytt_RS;

--Chạy bằng account ytt_RS
update ytt_sale x set x.DOB = (select a.dob from cos_rs.cos_people a where a.people_code = x.people_code fetch first row only);
update ytt_sale x set x.ADDRESS = (select a.VIR_ADDRESS from cos_rs.cos_people a where a.people_code = x.people_code fetch first row only);
update ytt_sale x set x.GENDER_NAME = (select B.GENDER_NAME from cos_rs.cos_people a, cos_rs.cos_gender b where a.gender_id = b.id and a.people_code = x.people_code fetch first row only);
update ytt_transfer x set x.DOB = (select a.dob from cos_rs.cos_people a where a.people_code = x.people_code fetch first row only);
update ytt_transfer x set x.ADDRESS = (select a.VIR_ADDRESS from cos_rs.cos_people a where a.people_code = x.people_code fetch first row only);
update ytt_transfer x set x.GENDER_NAME = (select B.GENDER_NAME from cos_rs.cos_people a, cos_rs.cos_gender b where a.gender_id = b.id and a.people_code = x.people_code fetch first row only);

--Chạy bằng account SYS
revoke select on COS_RS.COS_PEOPLE from ytt_RS;
revoke select on COS_RS.COS_GENDER from ytt_RS;