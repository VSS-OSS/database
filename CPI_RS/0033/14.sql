BEGIN
    DBMS_SCHEDULER.DROP_JOB(job_name => '"CPI_NEW"."J_MAKE_ENQUIRY_STATISTIC"',
                                defer => false,
                                force => false);
END;
