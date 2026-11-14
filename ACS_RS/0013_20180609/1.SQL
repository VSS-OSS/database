BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"ACS_RS"."J_DELETE_ACS_CREDENTIAL_DATA"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'DELETE FROM ACS_CREDENTIAL_DATA WHERE ((SYSDATE - TO_DATE(MODIFY_TIME,''YYYYMMDDHH24MISS'')) > 10);',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYHOUR=0',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"ACS_RS"."J_DELETE_ACS_CREDENTIAL_DATA"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"ACS_RS"."J_DELETE_ACS_CREDENTIAL_DATA"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"ACS_RS"."J_DELETE_ACS_CREDENTIAL_DATA"');
END;
