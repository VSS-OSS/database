BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"COS_RS"."J_AUTO_UPDATE_ADDRESS"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_UPDATE_ADDRESS.PRO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=MINUTELY;INTERVAL=2',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"COS_RS"."J_AUTO_UPDATE_ADDRESS"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"COS_RS"."J_AUTO_UPDATE_ADDRESS"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"COS_RS"."J_AUTO_UPDATE_ADDRESS"');
END;
