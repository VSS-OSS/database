--chạy tay: update dữ liệu lỗi: kết thúc điều trị nhưng không có out_time

--kiểm tra có tồn tại dữ liệu lỗi
select count(1) from his_treatment where IS_PAUSE = 1 and OUT_TIME is null;
--nếu > 0 thì có lỗi, thực hiện lệnh update sau

--lấy thời gian khóa viện phí update
update his_treatment a set a.out_time = a.fee_lock_time
where a.IS_PAUSE = 1 and a.OUT_TIME is null and a.fee_lock_time is not null;
--thực hiện lại câu select bên trên, nếu vẫn còn thì thực hiện tiếp lệnh update sau
--nếu dữ liệu đã hết thì chuyển đến (***)
--lấy thời gian giao dịch thanh toán gần nhất
update his_treatment a set a.out_time = (select b.transaction_time from his_transaction b 
where b.transaction_type_id = 3 and b.treatment_id = a.id order by b.transaction_time desc fetch first row only)
where a.IS_PAUSE = 1 and a.OUT_TIME is null
and exists (select 1 from his_transaction b where b.transaction_type_id = 3 and b.treatment_id = a.id);
--thực hiện lại câu select bên trên, nếu vẫn còn thì thực hiện tiếp lệnh update sau
--nếu dữ liệu đã hết thì chuyển đến (***)
--lấy thời sửa
update his_treatment a set a.out_time = a.modify_time
where a.IS_PAUSE = 1 and a.OUT_TIME is null;

--(***) Bổ sung constraint sau khi đã hết dữ liệu lỗi
ALTER TABLE "HIS_RS"."HIS_TREATMENT" ADD CONSTRAINT "HIS_TREATMENT_CHK14" CHECK (CASE WHEN IS_PAUSE = 1 THEN OUT_TIME ELSE 1 END IS NOT NULL) ENABLE;