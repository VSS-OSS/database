BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_DELETE_SERE_SERV"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_DELETE_SERE_SERV.PRO_DELETE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=WEEKLY;BYDAY=SUN;BYHOUR=0',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_DELETE_SERE_SERV"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_DELETE_SERE_SERV"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_DELETE_SERE_SERV"');
END;
