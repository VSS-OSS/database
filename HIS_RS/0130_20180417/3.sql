BEGIN
    DBMS_SCHEDULER.DROP_JOB(job_name => '"HIS_RS"."J_UPDATE_MEST_AVAILABLE"',
                                defer => false,
                                force => false);
END;