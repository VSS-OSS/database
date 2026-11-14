BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_RESET_CODE_BY_YEAR"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_RESET_CODE_BY_YEAR.PRO_RESET_CODE_BY_YEAR;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYHOUR=0;BYMINUTE=5',
            end_date => NULL,
            enabled => TRUE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_RESET_CODE_BY_YEAR"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_RESET_CODE_BY_YEAR"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_RESET_CODE_BY_YEAR"');
END;
