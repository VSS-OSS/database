--chay tay: chuyen cac thong tin duyet va thuc xuat tu exp_mest vao exp_mest_medicine/material/blood (do nghiep vu duyet va thuc xuat tung phan)

update his_exp_mest_medicine a set
a.EXP_LOGINNAME = (select b.EXP_LOGINNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_USERNAME = (select b.EXP_USERNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_TIME = (select b.EXP_TIME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_DATE = (select b.EXP_DATE from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_LOGINNAME = (select b.APPROVAL_LOGINNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_USERNAME = (select b.APPROVAL_USERNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_TIME = (select b.APPROVAL_TIME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only);

update his_exp_mest_material a set
a.EXP_LOGINNAME = (select b.EXP_LOGINNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_USERNAME = (select b.EXP_USERNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_TIME = (select b.EXP_TIME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_DATE = (select b.EXP_DATE from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_LOGINNAME = (select b.APPROVAL_LOGINNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_USERNAME = (select b.APPROVAL_USERNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_TIME = (select b.APPROVAL_TIME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only);

update his_exp_mest_blood a set
a.EXP_LOGINNAME = (select b.EXP_LOGINNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_USERNAME = (select b.EXP_USERNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_TIME = (select b.EXP_TIME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.EXP_DATE = (select b.EXP_DATE from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_LOGINNAME = (select b.APPROVAL_LOGINNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_USERNAME = (select b.APPROVAL_USERNAME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only),
a.APPROVAL_TIME = (select b.APPROVAL_TIME from his_exp_mest b where b.id = a.exp_mest_id fetch first row only);

UPDATE HIS_EXP_MEST_MEDICINE A SET
A.APPROVAL_DATE = (A.APPROVAL_TIME - MOD(A.APPROVAL_TIME, 1000000))
WHERE A.APPROVAL_TIME IS NOT NULL;

UPDATE HIS_EXP_MEST_MATERIAL A SET
A.APPROVAL_DATE = (A.APPROVAL_TIME - MOD(A.APPROVAL_TIME, 1000000))
WHERE A.APPROVAL_TIME IS NOT NULL;

UPDATE HIS_EXP_MEST_BLOOD A SET
A.APPROVAL_DATE = (A.APPROVAL_TIME - MOD(A.APPROVAL_TIME, 1000000))
WHERE A.APPROVAL_TIME IS NOT NULL;

