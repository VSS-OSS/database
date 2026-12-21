-- Chi muc duy nhat: moi luot dieu tri nhieu nhat MOT dong dien dieu tri do quy tac Cap cuu sinh.
-- Chan truong hop luot quet cua tien trinh nen va lop kiem tra tai cho cung them dong cho mot ho so.
-- Cot moi nen moi dong dang co deu NULL => khong dong nao vao chi muc, tao an toan tren bang dang co du lieu.
CREATE UNIQUE INDEX HIS_PATIENT_TYPE_ALTER_UK2 ON HIS_PATIENT_TYPE_ALTER
  (CASE WHEN IS_CREATED_BY_EMERGENCY = 1 AND NVL(IS_DELETE, 0) = 0 THEN TREATMENT_ID END);
