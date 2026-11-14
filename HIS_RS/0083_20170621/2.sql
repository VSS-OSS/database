--Bo sung fk bi sot

ALTER TABLE HIS_SERE_SERV_PTTT
ADD CONSTRAINT HIS_SERE_SERV_PTTT_FK9 FOREIGN KEY
(
  ICD_ID 
)
REFERENCES HIS_ICD
(
  ID 
)
ENABLE;

-- Neu bi loi thi kiem tra xem vi sao loi, neu ko the xu ly dc thi set null icd_id du lieu sere_serv_pttt va chay lai lenh tren