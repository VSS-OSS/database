ALTER TABLE HIS_SERE_SERV ADD (
  EMR_TOOLKIT_RECORD_ID   VARCHAR2(50 CHAR),
  EMR_TOOLKIT_VALID_UNTIL NUMBER(14,0),
  EMR_TOOLKIT_TIME        NUMBER(14,0)
);

COMMENT ON COLUMN HIS_SERE_SERV.EMR_TOOLKIT_RECORD_ID   IS 'Ma ban ghi cong EMRToolkit tra ve (Data.RecordId cua api/LabResult/Submit)';
COMMENT ON COLUMN HIS_SERE_SERV.EMR_TOOLKIT_VALID_UNTIL IS 'Het hieu luc lien thong do cong tu tinh - dang yyyyMMddHHmmss. Con hieu luc thi tien trinh khong gui lai';
COMMENT ON COLUMN HIS_SERE_SERV.EMR_TOOLKIT_TIME        IS 'Thoi diem day dich vu nay len cong - dang yyyyMMddHHmmss';
