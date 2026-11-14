CREATE OR REPLACE PACKAGE BODY PKG_DELETE_PROCESSING_LOCK
AS
    PROCEDURE PRO_DELETE
    IS
        V_ROWS NUMBER;
    BEGIN
        DELETE FROM HIS_PROCESSING_LOCK
        WHERE CREATE_TIME < TO_NUMBER(TO_CHAR(TRUNC(SYSDATE) - 1, 'YYYYMMDD') || '235959');

        V_ROWS := SQL%ROWCOUNT;

        COMMIT;

    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;

            -- Log lỗi (nếu có chuẩn log hệ thống)
            PRO_INSERT_DB_LOG(
                'PKG_DELETE_PROCESSING_LOCK.PRO_DELETE',
                SQLCODE || ' - ' || SQLERRM,
                'HIS_PROCESSING_LOCK'
            );
            RAISE;
    END PRO_DELETE;

END PKG_DELETE_PROCESSING_LOCK;