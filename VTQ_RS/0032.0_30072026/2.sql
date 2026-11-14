-- ============================================================================
-- [CHẠY TRÊN PROD] - schema VTQ_RS
-- Thêm CỘT MỚI vào bảng CŨ. An toàn chạy lại (cột đã có -> bỏ qua).
-- ============================================================================

SET SERVEROUTPUT ON

DECLARE
  PROCEDURE add_col(p_tab VARCHAR2, p_col VARCHAR2, p_def VARCHAR2) IS
    n NUMBER; t NUMBER;
  BEGIN
    -- Bỏ qua nếu BẢNG chưa tồn tại (an toàn nếu lỡ chạy trước 01) --
    SELECT COUNT(*) INTO t FROM user_tables WHERE table_name = p_tab;
    IF t = 0 THEN
      DBMS_OUTPUT.PUT_LINE('  ! Bang chua ton tai (bo qua) '||p_tab||' -> chay 01 truoc');
      RETURN;
    END IF;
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

  -- ---- Phòng thủ: cột xuất HĐ vé DỊCH VỤ (nếu VTQ_SERVICE* đã tạo từ bản 01 CŨ thiếu cột) ----
  -- Dịch vụ: đơn vị phát hành + mẫu số/ký hiệu
  add_col('VTQ_SERVICE', 'INVOICE_ISSUING_UNIT_ID', 'NUMBER(19)');
  add_col('VTQ_SERVICE', 'E_INVOICE_TYPE',          'VARCHAR2(50 CHAR)');
  add_col('VTQ_SERVICE', 'E_PATTERN',               'VARCHAR2(50 CHAR)');
  add_col('VTQ_SERVICE', 'E_SERIAL',                'VARCHAR2(50 CHAR)');
  -- Vé dịch vụ: thông tin hóa đơn đã xuất
  add_col('VTQ_SERVICE_TICKET', 'E_INVOICE_NO',   'VARCHAR2(50 CHAR)');
  add_col('VTQ_SERVICE_TICKET', 'E_SEARCH_KEY',   'VARCHAR2(100 CHAR)');
  add_col('VTQ_SERVICE_TICKET', 'EINVOICE_TIME',  'NUMBER(14)');
  add_col('VTQ_SERVICE_TICKET', 'E_PATTERN',      'VARCHAR2(50 CHAR)');
  add_col('VTQ_SERVICE_TICKET', 'E_SERIAL',       'VARCHAR2(50 CHAR)');
END;
/

-- Cột ẢO VIR_PRINT_CODE cho VTQ_SERVICE_TICKET (nếu bảng có sẵn nhưng THIẾU cột ảo).
-- Tách riêng vì cột ảo phải ADD bằng biểu thức, không dùng add_col ở trên.
DECLARE t NUMBER; c NUMBER;
BEGIN
  SELECT COUNT(*) INTO t FROM user_tables WHERE table_name='VTQ_SERVICE_TICKET';
  IF t > 0 THEN
    SELECT COUNT(*) INTO c FROM user_tab_columns
     WHERE table_name='VTQ_SERVICE_TICKET' AND column_name='VIR_PRINT_CODE';
    IF c = 0 THEN
      EXECUTE IMMEDIATE 'ALTER TABLE VTQ_RS.VTQ_SERVICE_TICKET ADD ('||
        'VIR_PRINT_CODE AS (CASE WHEN IS_GEN_QR=1 THEN ''SV|''||TO_CHAR(SERVICE_ID)||''|''||TICKET_GUID END) VIRTUAL)';
      DBMS_OUTPUT.PUT_LINE('  + Da them VTQ_SERVICE_TICKET.VIR_PRINT_CODE (virtual)');
    ELSE
      DBMS_OUTPUT.PUT_LINE('  = Da co (bo qua) VTQ_SERVICE_TICKET.VIR_PRINT_CODE');
    END IF;
  END IF;
END;
/
COMMIT;
