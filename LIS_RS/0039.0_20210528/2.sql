/*Neu chay bao loi thi vao tai khoan SYS chay cau lenh sau:
GRANT CREATE JOB TO LIS_RS;
*/
BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"LIS_RS"."J_INCREASE_BARCODE_TIME"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_INCREASE_BARCODE_TIME.PRO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=DAILY;BYTIME=230000',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => 'Tu dong tang barcode-time');

    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"LIS_RS"."J_INCREASE_BARCODE_TIME"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"LIS_RS"."J_INCREASE_BARCODE_TIME"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
    DBMS_SCHEDULER.enable(
             name => '"LIS_RS"."J_INCREASE_BARCODE_TIME"');
END;
