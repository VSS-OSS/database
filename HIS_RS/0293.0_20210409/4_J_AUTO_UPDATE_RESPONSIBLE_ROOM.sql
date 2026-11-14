BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_AUTO_UPDATE_RESPONSIBLE_ROOM"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_UPDATE_RESPONSIBLE_ROOM.PRO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=MINUTELY;BYMINUTE=5',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_UPDATE_RESPONSIBLE_ROOM"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_UPDATE_RESPONSIBLE_ROOM"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_AUTO_UPDATE_RESPONSIBLE_ROOM"');
END;
