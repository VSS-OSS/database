BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"SDA_RS"."J_DELETE_SDA_NOTIFY"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'DELETE SDA_NOTIFY WHERE (SYSDATE - TO_DATE(CREATE_TIME,''YYYYMMDDHH24MISS'')) > 14;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYHOUR=0',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"SDA_RS"."J_DELETE_SDA_NOTIFY"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"SDA_RS"."J_DELETE_SDA_NOTIFY"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"SDA_RS"."J_DELETE_SDA_NOTIFY"');
END;
