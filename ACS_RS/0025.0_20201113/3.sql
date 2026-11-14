BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"ACS_RS"."J_DELETE_ACS_TOKEN"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_DELETE_ACS_TOKEN.PRO_AUTO;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYHOUR=0',
            end_date => NULL,
            enabled => TRUE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"ACS_RS"."J_DELETE_ACS_TOKEN"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"ACS_RS"."J_DELETE_ACS_TOKEN"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"ACS_RS"."J_DELETE_ACS_TOKEN"');
END;
