CREATE OR REPLACE PACKAGE PKG_KSK_LOCK_EXPIRED_CONTRACTS AS
    /*
       Procedure: PRO_EXECUTE
       Mô tả: Tự động khóa các hợp đồng, nhóm dịch vụ và dịch vụ KSK khi hết hạn.
    */
    PROCEDURE PRO_EXECUTE;
END PKG_KSK_LOCK_EXPIRED_CONTRACTS;
/

CREATE OR REPLACE PACKAGE BODY PKG_KSK_LOCK_EXPIRED_CONTRACTS AS
    PROCEDURE PRO_EXECUTE IS
        v_current_time NUMBER;
    BEGIN
        v_current_time := TO_NUMBER(TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS'));

        -- 1. Cập nhật khóa hợp đồng (HIS_KSK_CONTRACT)
        UPDATE HIS_KSK_CONTRACT
        SET IS_ACTIVE = 0
        WHERE IS_ACTIVE = 1 
          AND IS_DELETE = 0 
          AND EXPIRY_DATE IS NOT NULL 
          AND EXPIRY_DATE <= v_current_time;
        
        -- 2. Cập nhật khóa nhóm dịch vụ (HIS_KSK)
        UPDATE HIS_KSK k
        SET k.IS_ACTIVE = 0
        WHERE k.IS_ACTIVE = 1 
          AND k.IS_DELETE = 0
          AND EXISTS (
              SELECT 1 FROM HIS_KSK_CONTRACT c 
              WHERE c.ID = k.KSK_CONTRACT_ID 
                AND c.IS_ACTIVE = 0
          );

        -- 3. Cập nhật khóa chi tiết dịch vụ (HIS_KSK_SERVICE)
        UPDATE HIS_KSK_SERVICE ks
        SET ks.IS_ACTIVE = 0
        WHERE ks.IS_ACTIVE = 1 
          AND ks.IS_DELETE = 0
          AND EXISTS (
              SELECT 1 FROM HIS_KSK k 
              WHERE k.ID = ks.KSK_ID 
                AND k.IS_ACTIVE = 0
          );

        COMMIT;
        
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END PRO_EXECUTE;
END PKG_KSK_LOCK_EXPIRED_CONTRACTS;
/