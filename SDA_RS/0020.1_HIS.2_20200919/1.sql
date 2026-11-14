WHENEVER SQLERROR EXIT FAILURE

--Neu la BV Da lieu TW thi ko can chay cau lenh nay
INSERT INTO SDA_HIDE_CONTROL (APP_CODE, MODULE_LINK, CONTROL_CODE, CONTROL_PATH, BRANCH_CODE) 
VALUES('HIS','HIS.Desktop.Plugins.ExamServiceReqExecute','btnMedisoftHistory','layoutControl1.Root.layoutControlItem1.layoutControl2.Root.lciMedisoftHistory.btnMedisoftHistory', &MA_CHI_NHANH);
Commit;