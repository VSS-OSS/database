DELETE FROM HIS_EXP_MEST_TYPE WHERE ID = 6; --Xóa loại xuất hoàn (nếu không thành công thì gọi khoakn)

select count(1) from his_imp_mest where imp_mest_type_id = 9; --neu co du lieu thi goi khoakn xu ly

update his_imp_mest_type set imp_mest_type_name = 'Bù lẻ' where id = 9;

insert into his_medi_stock_imty(MEDI_STOCK_ID,IMP_MEST_TYPE_ID,IS_AUTO_APPROVE,IS_AUTO_EXECUTE)
select a.id as medi_stock_id,b.id as imp_mest_type_id,1,1
from his_medi_stock a, his_imp_mest_type b
where a.IS_AUTO_APPROVE_IMP = 1 and a.IS_AUTO_EXECUTE_IMP = 1
order by a.id,b.id;

insert into his_medi_stock_imty(MEDI_STOCK_ID,IMP_MEST_TYPE_ID,IS_AUTO_APPROVE,IS_AUTO_EXECUTE)
select a.id as medi_stock_id,b.id as imp_mest_type_id,NULL,1
from his_medi_stock a, his_imp_mest_type b
where (a.IS_AUTO_APPROVE_IMP IS NULL OR a.IS_AUTO_APPROVE_IMP <> 1) and a.IS_AUTO_EXECUTE_IMP = 1
order by a.id,b.id;

insert into his_medi_stock_imty(MEDI_STOCK_ID,IMP_MEST_TYPE_ID,IS_AUTO_APPROVE,IS_AUTO_EXECUTE)
select a.id as medi_stock_id,b.id as imp_mest_type_id,1,NULL
from his_medi_stock a, his_imp_mest_type b
where a.IS_AUTO_APPROVE_IMP = 1 and (a.IS_AUTO_EXECUTE_IMP IS NULL OR a.IS_AUTO_EXECUTE_IMP <> 1)
order by a.id,b.id;

insert into his_medi_stock_exty(MEDI_STOCK_ID,exP_MEST_TYPE_ID,IS_AUTO_APPROVE,IS_AUTO_EXECUTE)
select a.id as medi_stock_id,b.id as exP_MEST_TYPE_ID,1,1
from his_medi_stock a, his_exp_mest_type b
where a.IS_AUTO_APPROVE_exP = 1 and a.IS_AUTO_EXECUTE_exP = 1
order by a.id,b.id;

insert into his_medi_stock_exty(MEDI_STOCK_ID,exP_MEST_TYPE_ID,IS_AUTO_APPROVE,IS_AUTO_EXECUTE)
select a.id as medi_stock_id,b.id as exP_MEST_TYPE_ID,NULL,1
from his_medi_stock a, his_exp_mest_type b
where (a.IS_AUTO_APPROVE_exP IS NULL OR a.IS_AUTO_APPROVE_exP <> 1) and a.IS_AUTO_EXECUTE_exP = 1
order by a.id,b.id;

insert into his_medi_stock_exty(MEDI_STOCK_ID,exP_MEST_TYPE_ID,IS_AUTO_APPROVE,IS_AUTO_EXECUTE)
select a.id as medi_stock_id,b.id as exP_MEST_TYPE_ID,1,NULL
from his_medi_stock a, his_exp_mest_type b
where a.IS_AUTO_APPROVE_exP = 1 and (a.IS_AUTO_EXECUTE_exP IS NULL OR a.IS_AUTO_EXECUTE_exP <> 1)
order by a.id,b.id;