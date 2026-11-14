BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_SET_NOT_TAKEN_BY_NO_EXECUTE"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_AUTO_SET_IS_NOT_TAKEN.PRO_EXECUTE_BY_IS_NO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=MINUTELY;INTERVAL=30',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_SET_NOT_TAKEN_BY_NO_EXECUTE"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_SET_NOT_TAKEN_BY_NO_EXECUTE"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_SET_NOT_TAKEN_BY_NO_EXECUTE"');
END;
