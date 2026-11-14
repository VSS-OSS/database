CREATE OR REPLACE TRIGGER HIS_TRANSACTION_8
  AFTER INSERT OR UPDATE OF IS_CANCEL ON HIS_TRANSACTION
  FOR EACH ROW
  WHEN (NEW.PATIENT_PACKAGE_ID IS NOT NULL)
DECLARE
  v_sign NUMBER := 0;   -- +1 cộng tiền, -1 trừ tiền
BEGIN
  IF INSERTING THEN
    -- phiếu mới chưa hủy → cộng
    IF NVL(:NEW.IS_CANCEL, 0) = 0 THEN
      v_sign := 1;
    END IF;
  ELSIF UPDATING THEN
    -- chỉ tác động đúng lần chuyển trạng thái, tránh trừ/cộng lặp
    IF NVL(:OLD.IS_CANCEL, 0) = 0 AND :NEW.IS_CANCEL = 1 THEN
      v_sign := -1;    -- vừa hủy → trừ ra
    ELSIF :OLD.IS_CANCEL = 1 AND NVL(:NEW.IS_CANCEL, 0) = 0 THEN
      v_sign := 1;     -- bỏ hủy → cộng lại
    END IF;
  END IF;

  IF v_sign <> 0 THEN
    IF :NEW.TRANSACTION_TYPE_ID = 3 THEN
      UPDATE HIS_PATIENT_PACKAGE
         SET TOTAL_PAID  = NVL(TOTAL_PAID, 0) + v_sign * NVL(:NEW.AMOUNT, 0)
       WHERE ID = :NEW.PATIENT_PACKAGE_ID;
    ELSIF :NEW.TRANSACTION_TYPE_ID = 2 THEN
      UPDATE HIS_PATIENT_PACKAGE
         SET TOTAL_REFUNDED = NVL(TOTAL_REFUNDED, 0) + v_sign * NVL(:NEW.AMOUNT, 0)
       WHERE ID = :NEW.PATIENT_PACKAGE_ID;
    END IF;
  END IF;
END;