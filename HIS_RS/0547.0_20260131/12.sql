CREATE OR REPLACE TRIGGER HIS_MEDI_RECORD_6
BEFORE INSERT OR UPDATE
ON HIS_MEDI_RECORD
FOR EACH ROW
DECLARE
    V_NODE_ID   NUMBER;
    V_FULL_PATH VARCHAR2(500);
BEGIN
    ----------------------------------------------------------------
    -- Chỉ xử lý khi có LOCATION_STORE_ID
    ----------------------------------------------------------------
    IF :NEW.LOCATION_STORE_ID IS NOT NULL THEN

        ----------------------------------------------------------------
        -- Chưa có vị trí đầy đủ → cấp mới
        ----------------------------------------------------------------
        IF :NEW.LOCATION_FULL_PATH IS NULL THEN

            PKG_ALLOCATE_LOCATION.SP_ALLOCATE_LOCATION(
                P_LOCATION_STORE_ID => :NEW.LOCATION_STORE_ID,
                O_NODE_ID           => V_NODE_ID,
                O_FULL_PATH         => V_FULL_PATH
            );

            :NEW.LOCATION_NODE_ID   := V_NODE_ID;
            :NEW.LOCATION_FULL_PATH := V_FULL_PATH;

        END IF;

        ----------------------------------------------------------------
        -- Nếu đã có FULL_PATH → giữ nguyên (không làm gì)
        ----------------------------------------------------------------
    END IF;

END;
/