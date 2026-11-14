BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"HIS_RS"."J_AUTO_SCAN_STOCK_DATA_ERROR"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_SCAN_STOCK_DATA_ERROR.PRO_SCAN;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYTIME=010000',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => 'Tiến trình quét lỗi dữ liệu kho hàng ngày');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_SCAN_STOCK_DATA_ERROR"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"HIS_RS"."J_AUTO_SCAN_STOCK_DATA_ERROR"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"HIS_RS"."J_AUTO_SCAN_STOCK_DATA_ERROR"');
END;
