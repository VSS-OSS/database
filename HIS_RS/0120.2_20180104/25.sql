--CHAY TAY: UPDATE DU LIEU CHO CHUYEN KHO (CAC NGHIEP VU BU/HOAN CO SO KHONG CAN XU LY VI CHUA CO DU LIEU)

UPDATE HIS_EXP_MEST_MEDICINE A SET A.CK_IMP_MEST_MEDICINE_ID = 
(SELECT B.ID 
FROM HIS_IMP_MEST_MEDICINE B JOIN HIS_IMP_MEST C ON B.IMP_MEST_ID = C.ID
WHERE C.IMP_MEST_TYPE_ID = 1 --CHUYEN KHO
AND C.CHMS_EXP_MEST_ID = A.EXP_MEST_ID
AND B.MEDICINE_ID = A.MEDICINE_ID
)
WHERE EXISTS (SELECT 1 FROM HIS_IMP_MEST D WHERE D.CHMS_EXP_MEST_ID = A.EXP_MEST_ID);

--KIEM TRA
--Ko can chay nua (khoakn)
/*
select count(1) 
from his_exp_mest_medicine a
join his_exp_mest b on a.exp_mest_id = b.id and b.exp_mest_type_id <> 3
where a.ck_imp_mest_medicine_id is not null; --PHAI = 0

select count(1) 
from his_exp_mest_medicine a
join his_exp_mest b on a.exp_mest_id = b.id and b.exp_mest_type_id = 3
where a.ck_imp_mest_medicine_id is not null; --SE > 0 NEU DA CO XUAT CHUYEN KHO

select count(1) 
from his_exp_mest_medicine a
join his_exp_mest b on a.exp_mest_id = b.id and b.exp_mest_type_id = 3
where a.ck_imp_mest_medicine_id is null
and exists (select null from HIS_IMP_MEST D WHERE D.CHMS_EXP_MEST_ID = A.EXP_MEST_ID);
--phai = 0. neu > 0 tuc la co nhap chuyen kho nhung chua dc update vao exp_mest_medicine. can kiem tra lai
*/