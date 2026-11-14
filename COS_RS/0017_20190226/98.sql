--scritp migrate dữ liệu
--thực hiện trước khi release (đợi dũng xử lý code trước)

grant select on aos_rs.aos_account to cos_rs; --chạy bằng account sys hoặc aos_rs

--chạy bằng account cos_rs
update cos_card a set a.is_create_account = 1 where a.card_stt_id = 3 and a.is_create_account is null and exists (select 1 from aos_rs.aos_account b where b.card_code = a.card_code);

revoke select on aos_rs.aos_account from cos_rs; --chạy bằng account sys hoặc aos_rs