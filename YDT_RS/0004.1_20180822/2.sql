BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"YDT_RS"."J_DELETE_DUPLICATE_TREATMENT"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'DECLARE
   tmp_treatment_code ydt_treatment.treatment_code%type;
   tmp_branch_code ydt_treatment.branch_code%type;
   tmp_id ydt_treatment.id%type;

   tmp_check number;

   CURSOR c_treatments is
     SELECT treatment_code, branch_code
      FROM ydt_treatment
      WHERE is_delete = 0
   GROUP BY treatment_code, branch_code
   HAVING count(id) > 1;
      
BEGIN
   open c_treatments;
   loop
     fetch c_treatments into tmp_treatment_code, tmp_branch_code;
     exit when c_treatments%notfound;
     begin
          select id into tmp_id
          from ydt_treatment
          where treatment_code = tmp_treatment_code 
          and branch_code = tmp_branch_code
          and is_delete = 0
          order by create_time desc
          fetch first rows only;

          update ydt_treatment set is_delete = 1
          where treatment_code = tmp_treatment_code
          and branch_code = tmp_branch_code
          and is_delete = 0
          and id <> tmp_id;
     end;
  end loop;
  close c_treatments;
  commit;
END;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYTIME=000000;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"YDT_RS"."J_DELETE_DUPLICATE_TREATMENT"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"YDT_RS"."J_DELETE_DUPLICATE_TREATMENT"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"YDT_RS"."J_DELETE_DUPLICATE_TREATMENT"');
END;
