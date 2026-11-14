--NEU DA TON TAI JOB VOI TEN TUONG TU THI
--TRUOC TIEN CAN THUC HIEN XOA JOB HIEN TAI DI
BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_UNLOCK_EXPIRED_BEAN"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_UNLOCK_EXPIRED_BEAN.PRO_SCAN;',
            number_of_arguments => 0,
            start_date => TO_TIMESTAMP_TZ('2017-11-30 12:45:11.298000000 ASIA/BANGKOK','YYYY-MM-DD HH24:MI:SS.FF TZR'),
            repeat_interval => 'FREQ=MINUTELY;INTERVAL=30',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_UNLOCK_EXPIRED_BEAN"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_UNLOCK_EXPIRED_BEAN"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_UNLOCK_EXPIRED_BEAN"');
END;
