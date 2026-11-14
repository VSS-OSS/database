ALTER TABLE HIS_TREATMENT ADD (VLG_CHECKIN_RESULT NUMBER(2) );
ALTER TABLE HIS_TREATMENT ADD (VLG_CHECKIN_DESC   VARCHAR2(4000) );
ALTER TABLE HIS_TREATMENT ADD (VLG_CHECKIN_TIME   NUMBER(14) );
ALTER TABLE HIS_TREATMENT ADD (VLG_EXAM_RESULT    NUMBER(2) );
ALTER TABLE HIS_TREATMENT ADD (VLG_EXAM_DESC      VARCHAR2(4000) );
ALTER TABLE HIS_TREATMENT ADD (VLG_EXAM_TIME      NUMBER(14) );

COMMENT ON COLUMN HIS_TREATMENT.VLG_CHECKIN_RESULT IS 'Trang thai day check-in len Cong tiep nhan KDLYT Vinh Long: null=chua day, 1=thanh cong, 2=that bai';
COMMENT ON COLUMN HIS_TREATMENT.VLG_CHECKIN_DESC   IS 'Ket qua day check-in (code + status + tracking_id, hoac noi dung loi)';
COMMENT ON COLUMN HIS_TREATMENT.VLG_CHECKIN_TIME   IS 'Thoi diem day check-in len Cong KDLYT Vinh Long';
COMMENT ON COLUMN HIS_TREATMENT.VLG_EXAM_RESULT    IS 'Trang thai day bat dau kham len Cong tiep nhan KDLYT Vinh Long: null=chua day, 1=thanh cong, 2=that bai';
COMMENT ON COLUMN HIS_TREATMENT.VLG_EXAM_DESC      IS 'Ket qua day bat dau kham (code + status + tracking_id, hoac noi dung loi)';
COMMENT ON COLUMN HIS_TREATMENT.VLG_EXAM_TIME      IS 'Thoi diem day bat dau kham len Cong KDLYT Vinh Long';