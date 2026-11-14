--select count(1) from HIS_HEIN_APPROVAL_BHYT where address is null or HEIN_TREATMENT_TYPE_CODE is null; 
--Neu = 0 thi moi set duoc not null (lien quan den script thuc hien truoc do 7.slq

ALTER TABLE HIS_HEIN_APPROVAL_BHYT  
MODIFY (ADDRESS NOT NULL);

ALTER TABLE HIS_HEIN_APPROVAL_BHYT  
MODIFY (HEIN_TREATMENT_TYPE_CODE NOT NULL);
