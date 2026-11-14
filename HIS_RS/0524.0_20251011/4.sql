create or replace TRIGGER "HIS_RS"."HIS_TRANSACTION_7" BEFORE UPDATE ON HIS_TRANSACTION FOR EACH ROW
DECLARE
PRAGMA AUTONOMOUS_TRANSACTION;
    V_COUNT NUMBER;
BEGIN
  -------------------------------------------------------------------
  -- Nếu giao dịch hiện tại là thanh toán (TRANSACTION_TYPE_ID = 3)
  -- và cập nhật sang trạng thái hủy (IS_CANCEL = 1)
  -- Không cho phép cập nhật nếu tồn tại giao dịch điều chỉnh gắn với giao dịch đang hủy
  -- IS_ADJUSTMENT = 1
  -- ORIGINAL_TRANSACTION_ID = ID giao dịch đang hủy
  -------------------------------------------------------------------
  IF UPDATING THEN
    IF :OLD.TRANSACTION_TYPE_ID = 3 
       AND :NEW.IS_CANCEL = 1 
       AND NVL(:OLD.IS_CANCEL,0) <> 1 THEN

       -- Kiểm tra tồn tại hóa đơn điều chỉnh gắn với giao dịch đang hủy
       SELECT COUNT(*) 
       INTO V_COUNT
       FROM HIS_TRANSACTION T
       WHERE T.IS_ADJUSTMENT = 1
         AND T.ORIGINAL_TRANSACTION_ID = :OLD.ID
         AND T.IS_CANCEL = 0; -- chưa hủy

       IF V_COUNT > 0 THEN
         RAISE_APPLICATION_ERROR(-20004, 'Không thể hủy giao dịch vì đã tồn tại hóa đơn điều chỉnh liên kết');
       END IF;
    END IF;
  END IF;
END;