--chạy tay: update dữ liệu lỗi: có thời gian khóa viện phí nhưng không có phòng, khoa khóa

--lấy ra 1 phòng thu ngân & khoa tương ứng (bất kỳ)
select room_id,department_id from v_his_cashier_room; --1425	30

--cập nhật dữ liệu lỗi
update his_treatment set FEE_LOCK_ROOM_ID = ..., FEE_LOCK_DEPARTMENT_ID = ... --copy room_id và department_id
where FEE_LOCK_TIME is not null and FEE_LOCK_ROOM_ID is null;

--Bổ sung constraint sau khi đã hết dữ liệu lỗi
ALTER TABLE "HIS_RS"."HIS_TREATMENT" ADD CONSTRAINT "HIS_TREATMENT_CHK4" CHECK (CASE WHEN FEE_LOCK_TIME IS NOT NULL THEN FEE_LOCK_ROOM_ID ELSE 1 END IS NOT NULL) ENABLE;
