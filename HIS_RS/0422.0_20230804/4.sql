create or replace TRIGGER "HIS_SERE_SERV_8" BEFORE UPDATE ON HIS_SERE_SERV FOR EACH ROW
DECLARE 
BEGIN
    --roleback dich vu khi sua truc tiep tren man hinh chi dinh
    IF (:OLD.IS_DELETE = 1 AND (:NEW.IS_DELETE IS NULL OR :NEW.IS_DELETE <> 1) AND :NEW.SERVICE_REQ_ID IS NULL) THEN
        :NEW.IS_DELETE := 1;
    END IF;
END;