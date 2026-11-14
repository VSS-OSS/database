BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_AUTO_UPDATE_AMOUNT_TEMP"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_UPDATE_SESE_AMOUNT_TEMP.PRO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYHOUR=0',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => 'Update AMOUNT_TEMP = AMOUNT_TEMP + 1 TRONG HIS_SERE_SERV');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_UPDATE_AMOUNT_TEMP"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_UPDATE_AMOUNT_TEMP"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_AUTO_UPDATE_AMOUNT_TEMP"');
END;
