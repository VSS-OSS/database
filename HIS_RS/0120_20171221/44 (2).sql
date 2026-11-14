--2 CONSTRAINTS SAU CO THE BI LOI, NGUYEN NHAN DO SERE_SERV BI "XOA" NEN K CO TREATMENT_ID VA SERVICE_REQ_ID
ALTER TABLE HIS_DERE_DETAIL  
MODIFY (TDL_TREATMENT_ID NOT NULL);

ALTER TABLE HIS_DERE_DETAIL  
MODIFY (TDL_SERVICE_REQ_ID NOT NULL);


--xu ly khi constraint ko thuc hien duoc vi sere_serv bi xoa ==> xoa cac dere_detail
--kiem tra xem co dung bi xoa khong
select count(1) from HIS_DERE_DETAIL where  TDL_SERVICE_REQ_ID IS NULL; --so luong dere_detail can xu ly

--xoa cac dere_detail co ton tai repay_id va sere_serv da bi xoa
delete from HIS_DERE_DETAIL a WHERE a.TDL_SERVICE_REQ_ID IS NULL and a.repay_id is not null
and exists (select 1 from his_sere_serv b where b.id = a.sere_serv_id and b.is_delete = 1);

--xoa cac dere_detail co deposit da bi huy va sere_serv da bi xoa
delete from HIS_DERE_DETAIL a WHERE a.TDL_SERVICE_REQ_ID IS NULL
and exists (select 1 from his_transaction b where b.id = a.deposit_id and b.is_cancel = 1)
and exists (select 1 from his_sere_serv b where b.id = a.sere_serv_id and b.is_delete = 1);

--xoa cac dere_detail co deposit_amount = 0
delete from HIS_DERE_DETAIL a WHERE a.TDL_SERVICE_REQ_ID IS NULL and a.deposit_amount = 0;

--cuoi cung van con sot lai du lieu (loi MOS ko check khi xoa sere_serv) thi update ve = 0
update his_dere_detail set tdl_service_req_id = 0 where tdl_service_req_id is null;

--sau do chay lai 2 constraint ben tren
ALTER TABLE HIS_DERE_DETAIL  
MODIFY (TDL_TREATMENT_ID NOT NULL);

ALTER TABLE HIS_DERE_DETAIL  
MODIFY (TDL_SERVICE_REQ_ID NOT NULL);