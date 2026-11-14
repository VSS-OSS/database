BEGIN
    DBMS_SCHEDULER.CREATE_JOB (
        job_name        => 'JOB_DELETE_PROCESSING_LOCK',
        job_type        => 'STORED_PROCEDURE',
        job_action      => 'PKG_DELETE_PROCESSING_LOCK.PRO_DELETE',
        start_date      => TRUNC(SYSDATE) + 1 + INTERVAL '1' HOUR,
        repeat_interval => 'FREQ=DAILY;BYHOUR=1;BYMINUTE=0;BYSECOND=0',
        enabled         => TRUE,
        comments        => 'Job xoa HIS_PROCESSING_LOCK qua han'
    );
END;