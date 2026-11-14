DECLARE
   tmp_treatment_id his_treatment.id%type;
   tmp_check number(2);
   tmp_check_out_time number(2);
   tmp_clinical_in_time his_treatment.clinical_in_time%type;
   tmp_out_time his_treatment.out_time%type;
   tmp_in_time his_treatment.in_time%type;
   --danh sach treatment
   CURSOR c_treatments is
     SELECT id
     FROM his_treatment;
BEGIN
   open c_treatments;
  loop
     fetch c_treatments into tmp_treatment_id;
     exit when c_treatments%notfound;
     begin
         select count(1) into tmp_check
         from v_his_patient_type_alter
         where treatment_id = tmp_treatment_id
         and treatment_type_id = 3;
         
         if tmp_check > 0 then
             select min(log_time) into tmp_clinical_in_time
             from v_his_patient_type_alter
             where treatment_id = tmp_treatment_id
             and treatment_type_id = 3;
             
             select count(1) into tmp_check_out_time
             from his_treatment
             where id = tmp_treatment_id and out_time is not null;
             
             if tmp_check_out_time > 0 then
                 select out_time into tmp_out_time
                 from his_treatment
                 where id = tmp_treatment_id;
                 
                 if (tmp_out_time < tmp_clinical_in_time) then
                     tmp_clinical_in_time := tmp_out_time;
                 end if;
             end if;
             
             select in_time into tmp_in_time
             from his_treatment
             where id = tmp_treatment_id;
             
             if (tmp_in_time > tmp_clinical_in_time) then
                 tmp_clinical_in_time := tmp_in_time;
             end if;
             
             update his_treatment set clinical_in_time = tmp_clinical_in_time where id = tmp_treatment_id;
             --DBMS_OUTPUT.PUT_LINE('update his_treatment set clinical_in_time = ' || to_char(tmp_clinical_in_time) || ' where id =' ||  to_char(tmp_treatment_id));
             
         end if;
     end;
  end loop;
  close c_treatments;
END;