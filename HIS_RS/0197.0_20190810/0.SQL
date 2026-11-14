--WHENEVER SQLERROR EXIT FAILURE

--neu thong bao da ton tai thi bo qua (do vien Tim da chay script nay)
ALTER TABLE HIS_MATERIAL_BEAN
ADD CONSTRAINT HIS_MATERIAL_BEAN_UK1 UNIQUE 
(
  DETACH_KEY 
)
ENABLE;


--neu thong bao da ton tai thi bo qua (do vien Tim da chay script nay)
CREATE INDEX HIS_EXP_MEST_INDEX21 ON HIS_EXP_MEST (TDL_SERVICE_REQ_CODE);

--neu thong bao da ton tai thi bo qua (do vien Tim da chay script nay)
CREATE INDEX HIS_EXP_MEST_INDEX22 ON HIS_EXP_MEST (TDL_TREATMENT_CODE);

--neu thong bao da ton tai thi bo qua (do vien Tim da chay script nay)
CREATE INDEX HIS_EXP_MEST_INDEX23 ON HIS_EXP_MEST (EXP_MEST_REASON_ID);

--neu thong bao da ton tai thi bo qua (do vien Tim da chay script nay)
CREATE INDEX HIS_SERVICE_REQ_INDEX34 ON HIS_SERVICE_REQ (SESSION_CODE);