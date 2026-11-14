--chạy tay: xử lý dữ liệu lỗi trạng thái

--kiểm tra hồ sơ đã khóa bhyt nhưng chưa khóa viện phí
select count(1) from his_treatment a where a.IS_LOCK_HEIN = 1 and IS_ACTIVE = 1;
--nếu tồn tại thì update dữ liệu
update his_treatment a set is_active = 0 where a.IS_LOCK_HEIN = 1 and a.IS_ACTIVE = 1;

--kiểm tra hồ sơ đã khóa viện phí nhưng chưa khóa điều trị
select count(1) from his_treatment a where (a.IS_ACTIVE IS NULL OR a.IS_ACTIVE <> 1) and a.is_pause is null;
--nếu tồn tại thì update dữ liệu
update his_treatment a set is_pause = 1 where (a.IS_ACTIVE IS NULL OR a.IS_ACTIVE <> 1) and a.is_pause is null;


--Bổ sung constraint sau khi đã hết dữ liệu lỗi
ALTER TABLE "HIS_RS"."HIS_TREATMENT" ADD CONSTRAINT "HIS_TREATMENT_CHK15" CHECK (CASE WHEN IS_LOCK_HEIN = 1 THEN IS_ACTIVE ELSE 0 END = 0) ENABLE;
ALTER TABLE "HIS_RS"."HIS_TREATMENT" ADD CONSTRAINT "HIS_TREATMENT_CHK16" CHECK (CASE WHEN IS_ACTIVE IS NULL OR IS_ACTIVE <> 1 THEN IS_PAUSE ELSE 1 END = 1) ENABLE;