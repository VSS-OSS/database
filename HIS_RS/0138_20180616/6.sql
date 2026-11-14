update his_patient b set b.career_code = (select a.career_code from his_career a where a.id = b.career_id);


--Cập nhật bổ sung 2 trường mã mới thêm vào patient, bằng cách so sánh với tên (đã có từ trước)
--2 dữ liệu này nằm trên SDA_RS
--nếu viện đang hoạt động (có bệnh nhân) mà thấy không update được bản ghi nào thì cần kiểm tra lại, nguyên nhân có thể do
--1-trường ethnic_name/national_name trong bảng patient bị null --> thế thì không sao bỏ qua, chuyển sang script tiếp theo
--2-trường ethnic_name/national_name trong bảng patient có dữ liệu nhưng không phải Kinh/Việt Nam --> sửa lại cho trùng khớp để update
update his_patient b set b.ethnic_code = '01' where ethnic_name = 'Kinh';
update his_patient b set b.national_code = 'VN' where national_name = 'Việt Nam';

commit;

--Coder: không viết tiếp vào script này