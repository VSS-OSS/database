-- Chi muc phuc vu truy van quet cua tien trinh nen (loc theo phong kham dau tien + gio tiep don).
-- Tao co dieu kien: vien nao da co chi muc tuong duong thi bo qua.
DECLARE
  V_COUNT NUMBER;
BEGIN
  SELECT COUNT(*) INTO V_COUNT FROM USER_INDEXES WHERE INDEX_NAME = 'HIS_TREATMENT_IDX_FIRST_EXAM';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'CREATE INDEX HIS_TREATMENT_IDX_FIRST_EXAM ON HIS_TREATMENT (TDL_FIRST_EXAM_ROOM_ID, IN_TIME)';
  END IF;
END;
/
