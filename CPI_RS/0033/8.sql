BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"CPI_NEW"."J_AUTO_ACTIVE_PERIOD"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_AUTO_ACTIVE_PERIOD.PRO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYTIME=001500',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"CPI_NEW"."J_AUTO_ACTIVE_PERIOD"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"CPI_NEW"."J_AUTO_ACTIVE_PERIOD"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"CPI_NEW"."J_AUTO_ACTIVE_PERIOD"');
END;
