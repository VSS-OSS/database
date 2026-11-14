ALTER TABLE HIS_SPECIALIST_EXAM 
ADD (URGENCY_LEVEL NUMBER(2) );

COMMENT ON COLUMN HIS_SPECIALIST_EXAM.URGENCY_LEVEL IS 'Muc do cua yeu cau moi. NULL = chua chon; 1 = Thuong; 2 = Khan. Khong co gia tri mac dinh — yeu cau moi khong chon muc do thi de trong';
