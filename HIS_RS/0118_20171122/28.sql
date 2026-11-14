--chay tay: xoa bang his_prescription

UPDATE HIS_SERVICE_REQ A SET
A.ADVISE = (SELECT B.ADVISE FROM HIS_PRESCRIPTION B WHERE A.ID = B.SERVICE_REQ_ID FETCH FIRST ROW ONLY),
A.USE_TIME = (SELECT B.USE_TIME FROM HIS_PRESCRIPTION B WHERE A.ID = B.SERVICE_REQ_ID FETCH FIRST ROW ONLY),
A.USE_TIME_TO = (SELECT B.USE_TIME_TO FROM HIS_PRESCRIPTION B WHERE A.ID = B.SERVICE_REQ_ID FETCH FIRST ROW ONLY),
A.REMEDY_COUNT = (SELECT B.REMEDY_COUNT FROM HIS_PRESCRIPTION B WHERE A.ID = B.SERVICE_REQ_ID FETCH FIRST ROW ONLY),
A.TREATMENT_TYPE_ID = (SELECT B.TREATMENT_TYPE_ID FROM HIS_PRESCRIPTION B WHERE A.ID = B.SERVICE_REQ_ID FETCH FIRST ROW ONLY)
WHERE SERVICE_REQ_TYPE_ID = 6;

ALTER TABLE "HIS_RS"."HIS_SERVICE_REQ" ADD CONSTRAINT "HIS_SERVICE_REQ_CHK8" CHECK (LENGTH(USE_TIME) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_SERVICE_REQ" ADD CONSTRAINT "HIS_SERVICE_REQ_CHK9" CHECK (LENGTH(USE_TIME_TO) = 14) ENABLE;
ALTER TABLE "HIS_RS"."HIS_SERVICE_REQ" ADD CONSTRAINT "HIS_SERVICE_REQ_CHK10" CHECK (USE_TIME <= USE_TIME_TO) ENABLE;


--cap nhat cho bang exp_mest
update his_exp_mest a set a.service_req_id = (select b.service_req_id from his_prescription b where b.exp_mest_id = a.id fetch first row only);

--kiem tra lai so lieu sau khi update
select count(1) from his_exp_mest where exp_mest_type_id = 1 and service_req_id is null; --neu so luong = 0 la perfect ==> chay den buoc (***)
--neu so luong > 0 thi tuc la ton tai exp_mest nhung khong ton tai prescription --> du lieu loi --> xoa exp_mest thua nay di
delete his_exp_mest where exp_mest_type_id = 1 and service_req_id is null;
--neu MAY MAN xoa duoc --> OK
--neu k xoa duoc do bi vuong vao du lieu lien quan: vd co phieu thu hoi 
--> thong bao lai cho khoakn, tiencb ve viec benh vien bi loi du lieu va chay tiep buoc (***)


-- (***)
drop table HIS_PRESCRIPTION;
drop sequence HIS_PRESCRIPTION_seq;