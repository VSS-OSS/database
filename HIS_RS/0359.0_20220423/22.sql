BEGIN
    DBMS_SCHEDULER.DROP_JOB(job_name => '"HIS_RS"."J_AUTO_UPDATE_AMOUNT_TEMP"',
                                defer => false,
                                force => false);
END;