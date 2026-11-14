BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_AUTO_SET_IS_NOT_TAKEN"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_CHECK_PRESCRIPTION.PRO_AUTO_SET_IS_NOT_TAKEN;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYHOUR=0',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_SET_IS_NOT_TAKEN"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_SET_IS_NOT_TAKEN"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_AUTO_SET_IS_NOT_TAKEN"');
END;
