grant select on aos_account to cos_rs; --chạy bằng account aos_rs

--kiểm tra bảng aos_account_type xem id của loại tài khoản ngân hàng MB là bao nhiêu (tôi đã kiểm tra, = 3, nếu không phải 3 thì sửa lại giá trị b.account_type_id = trong câu lệnh dưới)
--chạy bằng account cos_rs
update cos_card a set a.is_create_account = 1
where a.bank_code is not null and a.is_create_account is null and a.card_stt_id = 3
and exists (select 1 from aos_rs.aos_account b where b.service_code = a.service_code and b.account_type_id = 3);

revoke select on aos_account from cos_rs; --chạy bằng account aos_rs