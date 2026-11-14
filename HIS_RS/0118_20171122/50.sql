--chay tay: update bang his_hein_service_price phuc vu xoa bang his_hein_service

--kiem tra xem co hien tuong > 1 service su dung chung hein_service_id hay khong
select hein_service_id,count(1) from his_service group by hein_service_id having count(1) > 1;

--dem so luong truoc khi xu ly
select count(1) from his_hein_service_price; --so luong truoc khi xu ly

declare
  type t_dmbhyt is table of his_hein_service%rowtype;
  type t_dmdv is table of his_service%rowtype;
  v_bhyt t_dmbhyt;
  v_dv t_dmdv;
  v_dv_count number;
begin
  execute immediate 'select * from his_hein_service' bulk collect into v_bhyt;
  for j in v_bhyt.first..v_bhyt.last loop
    execute immediate 'select * from his_service where hein_service_id = ' || v_bhyt(j).id bulk collect into v_dv;
    v_dv_count := 0; --reset lai 0 truoc khi dem
    if v_dv.count > 0 then
      for i in v_dv.first..v_dv.last loop
        v_dv_count := v_dv_count + 1;
        if (v_dv_count = 1) then
          --dich vu dau tien, update du lieu gia dang co
          update his_hein_service_price set service_id = v_dv(i).id where hein_service_id = v_bhyt(j).id;
        else
          --dich vu thu 2 (tro di), clone (insert them) du lieu gia dang co bang
          insert into his_hein_service_price(HEIN_SERVICE_ID,LIMIT_PRICE,RATIO,FROM_TIME,TO_TIME,TREATMENT_FROM_TIME,TREATMENT_TO_TIME,NORMAL_PRICE,SERVICE_ID)
          select v_bhyt(j).id,LIMIT_PRICE,RATIO,FROM_TIME,TO_TIME,TREATMENT_FROM_TIME,TREATMENT_TO_TIME,NORMAL_PRICE,v_dv(i).id 
          from his_hein_service_price where HEIN_SERVICE_ID = v_bhyt(j).id fetch first row only;
        end if;
      end loop;
    end if;
  end loop;
end;

--dem so luong truoc khi xu ly
select count(1) from his_hein_service_price; --so luong sau khi xu ly

--xoa cac price ko su dung
delete from his_hein_service_price where service_id is null;

--chay 1 loat cac cau lenh sau
ALTER TABLE HIS_HEIN_SERVICE_PRICE 
DROP CONSTRAINT HIS_HEIN_SERVICE_PRICE_FK1;

ALTER TABLE HIS_HEIN_SERVICE_PRICE 
DROP COLUMN HEIN_SERVICE_ID;

ALTER TABLE HIS_HEIN_SERVICE_PRICE  
MODIFY (SERVICE_ID NOT NULL);

ALTER TABLE HIS_SERVICE 
DROP CONSTRAINT HIS_SERVICE_FK7;

ALTER TABLE HIS_SERVICE 
DROP COLUMN HEIN_SERVICE_BHYT_ID__DELETE;

ALTER TABLE HIS_SERVICE 
DROP COLUMN HEIN_SERVICE_ID;

drop table HIS_HEIN_SERVICE_BHYT_BK;
drop sequence HIS_HEIN_SERVICE_BHYT_BK_seq;

drop table HIS_HEIN_APPROVAL_BHYT_BK;
drop sequence HIS_HEIN_APPROVAL_BHYT_BK_seq;

drop table his_hein_service;
drop sequence his_hein_service_seq;