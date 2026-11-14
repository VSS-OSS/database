--chay tay script sau

--script update cua tiencb
update his_sere_serv_bill b
set b.tdl_treatment_id = (select ss.tdl_treatment_id from his_sere_serv ss where ss.id = b.sere_serv_id),
b.tdl_bill_type_id = (select bil.bill_type_id from his_bill bil where bil.id = b.bill_id);

--kiem tra lai
select count(1) from his_sere_serv_bill where tdl_treatment_id is null; --gia tri phai = 0. Neu > 0 thi goi khoakn, tiencb de kiem tra ly do roi moi chay tiep cau lenh ben duoi

ALTER TABLE HIS_SERE_SERV_BILL  
MODIFY (TDL_TREATMENT_ID NOT NULL);

CREATE OR REPLACE VIEW V_HIS_SERE_SERV_BILL
AS SELECT /*+ PARALLEL(5) */ SSBL.*,
SSV.SERVICE_ID,SSV.MEDICINE_ID,SSV.MATERIAL_ID,SSV.BLOOD_ID,SSV.SERVICE_REQ_ID,SSV.AMOUNT
FROM HIS_SERE_SERV_BILL SSBL
JOIN HIS_SERE_SERV SSV ON SSBL.SERE_SERV_ID = SSV.ID;

ALTER VIEW V_HIS_SERE_SERV_BILL
ADD CONSTRAINT V_HIS_SERE_SERV_BILL_ PRIMARY KEY
(
 ID
)
DISABLE;