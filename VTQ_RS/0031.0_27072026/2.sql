-- ============================================================================
-- [CHẠY TRÊN PROD] - schema VTQ_RS
-- Thêm CỘT MỚI vào bảng CŨ. An toàn chạy lại (cột đã có -> bỏ qua).
-- ============================================================================

SET SERVEROUTPUT ON

DECLARE
  PROCEDURE add_col(p_tab VARCHAR2, p_col VARCHAR2, p_def VARCHAR2) IS
    n NUMBER;
  BEGIN
    SELECT COUNT(*) INTO n FROM user_tab_columns
    WHERE table_name = p_tab AND column_name = p_col;
    IF n = 0 THEN
      EXECUTE IMMEDIATE 'ALTER TABLE '||p_tab||' ADD ('||p_col||' '||p_def||')';
      DBMS_OUTPUT.PUT_LINE('  + Da them '||p_tab||'.'||p_col);
    ELSE
      DBMS_OUTPUT.PUT_LINE('  = Da co (bo qua) '||p_tab||'.'||p_col);
    END IF;
  END;
BEGIN
  -- Cờ cấu hình trên địa điểm (Việc 20464 / Việc 2 / Việc 1)
  add_col('VTQ_VISIT_PLACE', 'IS_INVOICE_USING_UNIT', 'NUMBER(2)');
  add_col('VTQ_VISIT_PLACE', 'IS_MULTI_TYPE_GROUP',   'NUMBER(2)');
  add_col('VTQ_VISIT_PLACE', 'IS_MULTI_SERVICE',      'NUMBER(2)');

  -- Luồng EinvoiceInfo: FK vé -> thông tin người mua HĐ
  add_col('VTQ_TICKET', 'EINVOICE_INFO_ID', 'NUMBER(19)');

  -- Vé đoàn (Việc 2) - nếu PROD chưa có (đã có sẽ tự bỏ qua)
  add_col('VTQ_TICKET', 'GROUP_TICKET_CODE',   'VARCHAR2(50)');
  add_col('VTQ_TICKET', 'GROUP_TICKET_NUMBER', 'VARCHAR2(20)');
END;
/
COMMIT;
