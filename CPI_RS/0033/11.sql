BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
            job_name => '"CPI_NEW"."J_MAKE_ENQUIRY_STATISTIC"',
            job_type => 'PLSQL_BLOCK',
            job_action => 'PKG_MAKE_ENQUIRY_STATISTIC.PRO_EXECUTE;',
            number_of_arguments => 0,
            start_date => NULL,
            repeat_interval => 'FREQ=MINUTELY;INTERVAL=10',
            end_date => NULL,
            enabled => FALSE,
            auto_drop => FALSE,
            comments => '');

         
     
 
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"CPI_NEW"."J_MAKE_ENQUIRY_STATISTIC"', 
             attribute => 'store_output', value => TRUE);
    DBMS_SCHEDULER.SET_ATTRIBUTE( 
             name => '"CPI_NEW"."J_MAKE_ENQUIRY_STATISTIC"', 
             attribute => 'logging_level', value => DBMS_SCHEDULER.LOGGING_OFF);
      
   
  
    
    DBMS_SCHEDULER.enable(
             name => '"CPI_NEW"."J_MAKE_ENQUIRY_STATISTIC"');
END;
