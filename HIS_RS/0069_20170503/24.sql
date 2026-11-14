drop trigger "HIS_RS"."HIS_SERE_SERV_4";
drop trigger "HIS_RS"."HIS_SERE_SERV_5";
drop trigger "HIS_RS"."HIS_SERE_SERV_6";

update his_sere_serv a set a.HEIN_APPROVAL_ID = (select b.HEIN_APPROVAL_ID from his_sere_serv_hein b where a.id = b.id);

--kiem tra
select count(1) from his_sere_serv a where exists (select 1 from his_sere_serv_hein b where a.id = b.id and  a.HEIN_APPROVAL_ID <> b.HEIN_APPROVAL_ID); --phai bang 0

drop table "HIS_RS"."HIS_SERE_SERV_HEIN";
drop view "HIS_RS"."V_HIS_SERE_SERV_HEIN";


