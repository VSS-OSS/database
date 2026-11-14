--chay tay script nay
UPDATE HIS_PRESCRIPTION P SET P.TDL_TREATMENT_ID = (SELECT S.TREATMENT_ID FROM HIS_SERVICE_REQ S WHERE S.ID = P.SERVICE_REQ_ID);
--kiem tra
select count(1) from his_prescription where tdl_treatment_id is null; -- phai = 0. neu # 0 thi bao cho khoa, tiencb xu ly. neu = 0 thi chay tiep cau lenh ben duoi

ALTER TABLE HIS_PRESCRIPTION  
MODIFY (TDL_TREATMENT_ID NOT NULL);
