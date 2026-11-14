CREATE OR REPLACE TRIGGER HIS_RS.HIS_LOCATION_STORE_3
AFTER INSERT OR UPDATE OF PARENT_ID ON HIS_RS.HIS_LOCATION_STORE
BEGIN
    -- 1. Cập nhật LEVEL_NUMBER cho toàn bộ cây dựa trên cấu trúc PARENT_ID thực tế
    -- Sử dụng Merge để tối ưu hiệu năng
    MERGE INTO HIS_RS.HIS_LOCATION_STORE target
    USING (
        SELECT ID, LEVEL as calculated_level
        FROM HIS_RS.HIS_LOCATION_STORE
        START WITH PARENT_ID IS NULL
        CONNECT BY PRIOR ID = PARENT_ID
    ) source
    ON (target.ID = source.ID)
    WHEN MATCHED THEN
        UPDATE SET target.LEVEL_NUMBER = source.calculated_level;

    -- 2. Cập nhật IS_LEAF
    -- Những thằng nào là cha của ai đó thì IS_LEAF = 0, còn lại = 1
    UPDATE HIS_RS.HIS_LOCATION_STORE p
    SET IS_LEAF = CASE 
        WHEN EXISTS (SELECT 1 FROM HIS_RS.HIS_LOCATION_STORE c WHERE c.PARENT_ID = p.ID) THEN 0 
        ELSE 1 
    END;
END;
