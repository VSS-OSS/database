--CHẠY TAY
--script cua tiếncb. chạy sai gọi tiến
--mục đích: xóa các module lặp (nếu có) của ứng dụng his, thẻ nhằm đánh uk application_id - module_link cho bảng acs_module

--BƯỚC KIỂM TRA
select module_link, application_id
from acs_module a
where APPLICATION_ID IN (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE IN ('HIS'))
group by module_link, application_id
having count(1) > 1;
--NẾU CÂU LỆNH KHÔNG RA DỮ LIỆU NÀO THÌ BỎ QUA KHÔNG CẦN CHẠY TIẾP SCRIPT NÀY


--NẾU CÓ DỮ LIỆU TRÙNG LẶP, THÌ CHẠY ĐOẠN PLSQL DƯỚI ĐÂY
DECLARE
    tmp_id number;
    tmp_application_id number;
    tmp_module_link varchar(500);
    
    tmp_id_1 number;
    tmp_module_link_1 varchar(500);
    
    tmp_id_first number;
    
    CURSOR c_modules is
      select module_link, application_id
      from acs_module a
	  where APPLICATION_ID IN (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE IN ('HIS'))
      group by module_link, application_id
      having count(1) > 1;
    
    CURSOR c_module_alls is
      select id, module_link
      from acs_module a
      where module_link in 
      (select module_link
      from acs_module a
	  where APPLICATION_ID IN (SELECT ID FROM ACS_APPLICATION WHERE APPLICATION_CODE IN ('HIS'))
      group by module_link, application_id
      having count(1) > 1);
BEGIN
    open c_modules;
    loop
      fetch c_modules into tmp_module_link, tmp_application_id;
      exit when c_modules%notfound;
      begin
          tmp_id_first := 0;
          open c_module_alls;
            loop
              fetch c_module_alls into tmp_id_1, tmp_module_link_1;
              exit when c_module_alls%notfound;
              begin
                 if tmp_module_link_1 = tmp_module_link then
                     if tmp_id_first = 0 then
                        tmp_id_first := tmp_id_1;
                     else
                        --cap nhat toan bo module_role sang module dau tien
                       update acs_module_role r
                       set r.module_id = tmp_id_first
                       where r.module_id = tmp_id_1
                       and not exists (select 1 from acs_module_role r1 where r1.module_id = tmp_id_first and r1.role_id = r.role_id);
                       
                       --xoa du lieu cu
                       delete acs_module_role r where module_id = tmp_id_1 ;
                       
                       delete acs_module where id = tmp_id_1;
                     end if;
                 end if;
              end;
           end loop;
           close c_module_alls;
      end;
   end loop;
   close c_modules;
END;
--SAU KHI CHẠY XONG, CHẠY LẠI CÂU TRUY VẤN DỮ LIỆU TRÙNG LẶP BÊN TRÊN ĐỂ KIỂM TRA LẠI
--NẾU VẪN TỒN TẠI DỮ LIỆU TRÙNG, THÌ GỌI TIẾNCB HOẶC KHOAKN ĐỂ XỬ LÝ, VÌ SẼ KHÔNG THỂ CHẠY ĐƯỢC SCRIPT TIẾP THEO