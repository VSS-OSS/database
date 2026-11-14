-- ============================================================================
-- [CHẠY TRÊN PROD - và dùng được cho TEST] - schema VTQ_RS
-- SCRIPT CHỮA LÀNH cơ chế sinh ID cho 6 bảng Việc 1/20464/EinvoiceInfo.
-- An toàn chạy lại nhiều lần (idempotent). Làm 2 việc cho MỖI bảng:
--   (1) Nếu có trigger INSERT của bộ DDL này (TRG_<tbl>) TRÙNG với trigger gốc
--       khác -> DROP trigger + sequence của bộ DDL (TRG_/SEQ_) để chỉ còn 1 cơ chế.
--   (2) Đẩy MỌI sequence mà trigger INSERT còn lại đang dùng -> vượt qua MAX(ID)
--       (chống lỗi ORA-00001 trùng khóa do sequence đứng sau dữ liệu seed tay).
-- Cuối file: in ra trạng thái để kiểm tra.
-- KHÔNG xóa dữ liệu. KHÔNG đụng bảng không tồn tại.
-- ============================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED

DECLARE
  TYPE tlist IS TABLE OF VARCHAR2(30);
  tabs tlist := tlist('VTQ_SERVICE_TYPE','VTQ_INVOICE_ISSUING_UNIT','VTQ_EINVOICE_INFO',
                      'VTQ_SERVICE','VTQ_SERVICE_PLACE','VTQ_SERVICE_TICKET');
  v_exists NUMBER; n_mine NUMBER; n_other NUMBER;
  v_max NUMBER; v_cur NUMBER; n_ins_trg NUMBER;
BEGIN
  FOR i IN 1..tabs.COUNT LOOP
    SELECT COUNT(*) INTO v_exists FROM all_tables WHERE owner='VTQ_RS' AND table_name=tabs(i);
    IF v_exists = 0 THEN
      DBMS_OUTPUT.PUT_LINE('== '||tabs(i)||': BANG KHONG TON TAI -> bo qua');
      CONTINUE;
    END IF;

    -- (1) Gỡ trigger/sequence TRÙNG của bộ DDL (TRG_/SEQ_) nếu có trigger gốc khác
    SELECT COUNT(*) INTO n_mine  FROM all_triggers
      WHERE owner='VTQ_RS' AND trigger_name='TRG_'||tabs(i);
    SELECT COUNT(*) INTO n_other FROM all_triggers
      WHERE owner='VTQ_RS' AND table_name=tabs(i)
        AND UPPER(triggering_event) LIKE '%INSERT%'
        AND trigger_name <> 'TRG_'||tabs(i);
    IF n_mine > 0 AND n_other > 0 THEN
      BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER VTQ_RS.TRG_'||tabs(i);
        DBMS_OUTPUT.PUT_LINE('== '||tabs(i)||': DROP trigger trung TRG_'||tabs(i));
      EXCEPTION WHEN OTHERS THEN NULL; END;
      BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE VTQ_RS.SEQ_'||tabs(i);
        DBMS_OUTPUT.PUT_LINE('== '||tabs(i)||': DROP sequence trung SEQ_'||tabs(i));
      EXCEPTION WHEN OTHERS THEN NULL; END;
    END IF;

    -- (2) Đẩy mọi sequence trigger INSERT còn lại đang dùng -> vượt max(ID)
    EXECUTE IMMEDIATE 'SELECT NVL(MAX(ID),0) FROM VTQ_RS.'||tabs(i) INTO v_max;
    FOR s IN (
      SELECT DISTINCT d.referenced_name nm
      FROM all_dependencies d
      JOIN all_triggers t ON t.owner=d.owner AND t.trigger_name=d.name
      WHERE d.owner='VTQ_RS' AND d.type='TRIGGER' AND d.referenced_type='SEQUENCE'
        AND t.table_name=tabs(i) AND UPPER(t.triggering_event) LIKE '%INSERT%'
    ) LOOP
      LOOP
        EXECUTE IMMEDIATE 'SELECT VTQ_RS.'||s.nm||'.NEXTVAL FROM DUAL' INTO v_cur;
        EXIT WHEN v_cur > v_max;
      END LOOP;
      DBMS_OUTPUT.PUT_LINE('== '||tabs(i)||': seq '||s.nm||' -> '||v_cur||' (max ID='||v_max||')');
    END LOOP;

    -- Cảnh báo nếu bảng KHÔNG có trigger INSERT nào (sẽ không sinh được ID)
    SELECT COUNT(*) INTO n_ins_trg FROM all_triggers
      WHERE owner='VTQ_RS' AND table_name=tabs(i) AND UPPER(triggering_event) LIKE '%INSERT%';
    IF n_ins_trg = 0 THEN
      DBMS_OUTPUT.PUT_LINE('== '||tabs(i)||': !!! CANH BAO: KHONG co trigger INSERT sinh ID -> chay 01_PROD_create_tables.sql');
    END IF;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('=== HOAN TAT CHUA LANH ===');
END;
/

-- ---------- KIỂM TRA TRẠNG THÁI CUỐI ----------
-- Mỗi bảng nên còn ĐÚNG 1 trigger INSERT + sequence tương ứng đã vượt max(ID).
SELECT t.table_name,
       LISTAGG(t.trigger_name, ', ') WITHIN GROUP (ORDER BY t.trigger_name) AS insert_triggers,
       COUNT(*) AS so_trigger
FROM all_triggers t
WHERE t.owner='VTQ_RS'
  AND t.table_name IN ('VTQ_SERVICE_TYPE','VTQ_INVOICE_ISSUING_UNIT','VTQ_EINVOICE_INFO',
                       'VTQ_SERVICE','VTQ_SERVICE_PLACE','VTQ_SERVICE_TICKET')
  AND UPPER(t.triggering_event) LIKE '%INSERT%'
GROUP BY t.table_name
ORDER BY t.table_name;
