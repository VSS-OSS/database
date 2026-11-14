BEGIN
    -- Xóa job nếu đã tồn tại trước đó để tạo mới
    BEGIN
        DBMS_SCHEDULER.DROP_JOB(job_name => 'JOB_AUTO_LOCK_KSK_CONTRACTS');
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END;

    -- Tạo Job
    DBMS_SCHEDULER.CREATE_JOB (
        job_name        => 'JOB_AUTO_LOCK_KSK_CONTRACTS',
        job_type        => 'STORED_PROCEDURE',
        job_action      => 'PKG_KSK_LOCK_EXPIRED_CONTRACTS.PRO_EXECUTE',
        start_date      => TRUNC(SYSDATE) + 2/24, -- Bắt đầu từ 2h sáng hôm nay/mai
        repeat_interval => 'FREQ=DAILY; BYHOUR=2; BYMINUTE=0; BYSECOND=0',
        enabled         => TRUE,
        comments        => 'Tu dong khoa hop dong KSK va dich vu lien quan luc 2h sang hang ngay'
    );
END;
/