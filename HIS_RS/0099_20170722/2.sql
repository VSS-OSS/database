insert into his_exp_mest_medicine(exp_mest_id, medicine_id, amount, price, vat_ratio, medicine_bean_id, medicine_paty_id, tutorial, medicine_use_form_id, in_execute,
json_medicine_bean_id, discount, use_time_to, creator_amount, description, num_order, is_expend)
select exp_mest_id, medicine_id,amount, price, vat_ratio, medicine_bean_id, medicine_paty_id, tutorial, medicine_use_form_id, 1,
json_medicine_bean_id, discount, use_time_to, creator_amount, description, num_order, is_expend
from v_his_exp_mest_medicine where exp_mest_stt_id in (4, 5);

insert into his_exp_mest_material(exp_mest_id, material_id, amount, price, vat_ratio, material_bean_id, material_paty_id, in_execute,
json_material_bean_id, discount, creator_amount, description, num_order, is_expend)
select exp_mest_id, material_id, amount, price, vat_ratio, material_bean_id, material_paty_id, 1,
json_material_bean_id, discount, creator_amount, description, num_order, is_expend
from v_his_exp_mest_material where exp_mest_stt_id in (4, 5);