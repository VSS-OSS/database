--chạy tay
--update dữ liệu để bổ sung constraint
update his_medicine_bean set is_active = 0 where exp_mest_medicine_id is not null and (is_active is null or is_active <> 0);
update his_material_bean set is_active = 0 where exp_mest_material_id is not null and (is_active is null or is_active <> 0);

ALTER TABLE "HIS_RS"."HIS_MEDICINE_BEAN" ADD CONSTRAINT "HIS_MEDICINE_BEAN_CHK4" CHECK (CASE WHEN EXP_MEST_MEDICINE_ID IS NOT NULL THEN IS_ACTIVE ELSE 0 END  = 0) ENABLE;
ALTER TABLE "HIS_RS"."HIS_MATERIAL_BEAN" ADD CONSTRAINT "HIS_MATERIAL_BEAN_CHK4" CHECK (CASE WHEN EXP_MEST_MATERIAL_ID IS NOT NULL THEN IS_ACTIVE ELSE 0 END  = 0) ENABLE;

--không viết tiếp vào script này nữa