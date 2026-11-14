--NEU DA TON TAI JOB VOI TEN TUONG TU THI
--TRUOC TIEN CAN THUC HIEN XOA JOB HIEN TAI DI
BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_UPDATE_MEST_AVAILABLE"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_MEDI_STOCK_AVAILABLE.PRO_METY_SCAN;
PKG_MEDI_STOCK_AVAILABLE.PRO_MATY_SCAN;
PKG_MEDI_STOCK_AVAILABLE.PRO_BLTY_SCAN;',
            number_of_arguments => 0,
            start_date => TO_TIMESTAMP_TZ('2017-11-30 12:45:11.298000000 ASIA/BANGKOK','YYYY-MM-DD HH24:MI:SS.FF TZR'),
            repeat_interval => 'FREQ=DAILY;BYHOUR=00;BYMINUTE=00',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_UPDATE_MEST_AVAILABLE"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_UPDATE_MEST_AVAILABLE"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_UPDATE_MEST_AVAILABLE"');
END;
