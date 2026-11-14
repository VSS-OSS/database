BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_UPDATE_AMOUNT_TEMP_BORROW"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_UPDATE_AMOUNT_TEMP_BORROW.PRO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYHOUR=12;BYMINUTE=2',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_UPDATE_AMOUNT_TEMP_BORROW"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_UPDATE_AMOUNT_TEMP_BORROW"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_UPDATE_AMOUNT_TEMP_BORROW"');
END;
