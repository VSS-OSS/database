-- Chi muc duy nhat: moi luot dieu tri nhieu nhat MOT dong dien dieu tri do quy tac Cap cuu sinh.
-- Chan truong hop luot quet cua tien trinh nen va lop kiem tra tai cho cung them dong cho mot ho so.
-- Cot moi nen moi dong dang co deu NULL => khong dong nao vao chi muc, tao an toan tren bang dang co du lieu.
-- Chi muc phuc vu truy van quet cua tien trinh nen (loc theo phong kham dau tien + gio tiep don).
-- Ca hai chi muc tao co dieu kien trong MOT khoi PL/SQL: vien nao da co thi bo qua, chay lai nhieu lan van an toan.
DECLARE
  V_COUNT NUMBER;
BEGIN
  SELECT COUNT(*) INTO V_COUNT FROM USER_INDEXES WHERE INDEX_NAME = 'HIS_PATIENT_TYPE_ALTER_UK2';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'CREATE UNIQUE INDEX HIS_PATIENT_TYPE_ALTER_UK2 ON HIS_PATIENT_TYPE_ALTER (CASE WHEN IS_CREATED_BY_EMERGENCY = 1 AND NVL(IS_DELETE, 0) = 0 THEN TREATMENT_ID END)';
  END IF;

  SELECT COUNT(*) INTO V_COUNT FROM USER_INDEXES WHERE INDEX_NAME = 'HIS_TREATMENT_IDX_FIRST_EXAM';
  IF V_COUNT = 0 THEN
    EXECUTE IMMEDIATE 'CREATE INDEX HIS_TREATMENT_IDX_FIRST_EXAM ON HIS_TREATMENT (TDL_FIRST_EXAM_ROOM_ID, IN_TIME)';
  END IF;
END;
/
