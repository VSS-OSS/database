--Kiem tra du lieu loi phuc vu set not null truong json_material_bean_id & json_medicine_bean_id
select count(1) from his_exp_mest_medicine where json_medicine_bean_id is null;
select count(1) from his_exp_mest_material where json_material_bean_id is null;

update his_exp_mest_medicine set json_medicine_bean_id = '[' || medicine_bean_id || ']' where json_medicine_bean_id is null and medicine_bean_id is not null;
update his_exp_mest_material set json_material_bean_id = '[' || material_bean_id || ']' where json_material_bean_id is null and material_bean_id is not null;

select count(1) from his_exp_mest_medicine where json_medicine_bean_id is null;
select count(1) from his_exp_mest_material where json_material_bean_id is null;

ALTER TABLE HIS_EXP_MEST_MEDICINE  
MODIFY (JSON_MEDICINE_BEAN_ID NOT NULL);

ALTER TABLE HIS_EXP_MEST_MATERIAL  
MODIFY (JSON_MATERIAL_BEAN_ID NOT NULL);

