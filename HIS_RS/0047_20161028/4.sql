update his_exp_mest_medicine
set json_medicine_bean_id = '[' || to_char(medicine_bean_id) || ']'
where json_medicine_bean_id is null;

update his_exp_mest_material
set json_material_bean_id = '[' || to_char(material_bean_id) || ']'
where json_material_bean_id is null;