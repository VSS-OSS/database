ALTER TABLE HIS_SERVICE_REQ ADD (
  EMR_TOOLKIT_RESULT NUMBER(1,0),
  EMR_TOOLKIT_DESC   VARCHAR2(1000 CHAR),
  EMR_TOOLKIT_TIME   NUMBER(14,0)
);

COMMENT ON COLUMN HIS_SERVICE_REQ.EMR_TOOLKIT_RESULT IS 'Trang thai day ket qua CLS len cong EMRToolkit: NULL/0=Chua gui, 1=Thanh cong, 2=That bai (tien trinh nen quet lai)';
COMMENT ON COLUMN HIS_SERVICE_REQ.EMR_TOOLKIT_DESC   IS 'Ly do that bai gan nhat khi day len cong EMRToolkit';
COMMENT ON COLUMN HIS_SERVICE_REQ.EMR_TOOLKIT_TIME   IS 'Thoi diem day gan nhat - dang yyyyMMddHHmmss';
