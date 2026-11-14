--migrate du lieu issue_time tu cos_card sang cer_ca
--đọc kỹ hướng dẫn và chạy từng bước

--1. gán quyền select bảng cos_card cho tài khoản cer_rs
--đăng nhập bằng tài khoản sys và chạy câu lệnh sau
grant select on cos_rs.cos_card to cer_rs;

--2. update dữ liệu bảng cer_ca bằng tài khoản cer_rs (sau khi được gán quyền)
update cer_ca a set a.issue_time = (select b.issue_time from cos_rs.cos_card b where a.card_code = b.card_code);
commit;

--3. gỡ quyền select bảng cos_card khỏi tài khoản cer_rs
--đăng nhập bằng tài khoản sys và chạy câu lệnh sau
revoke select on cos_rs.cos_card from cer_rs;