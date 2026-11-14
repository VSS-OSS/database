-- =====================================================================================================
-- Index phuc vu bao cao thong ke khoang dai (6 thang - 1 nam):
--   api/VtqTicket/GetStatistic  : nhanh ve thuong loc EXP_PMS_PLACE_CODE + VIR_EXPORT_DATE
--   api/VtqService/Statistic    : loc PMS_PLACE_CODE + EXPORT_TIME
--
-- IDEMPOTENT: chi tao khi bang CHUA co index nao bat dau bang dung cac cot nay. Chay lai nhieu lan khong sao.
-- Tao ONLINE (Enterprise Edition) => khong khoa ghi VTQ_TICKET, van ban ve binh thuong trong luc tao.
--   Neu DB khong ho tro ONLINE (ORA-00439) script tao kieu thuong => KHOA GHI bang trong luc tao
--   => khi do phai chay NGOAI GIO BAN VE.
-- VTQ_TICKET rat lon: tao index co the mat vai phut - vai chuc phut.
-- Chay thu (chi in lenh, khong tao): doi v_dry_run := TRUE.
-- Go bo neu can: DROP INDEX VTQ_TICKET_IDX_PLACE_DATE; DROP INDEX VTQ_SERVICE_TICKET_IDX_PLACE_TIME;
-- =====================================================================================================
SET SERVEROUTPUT ON
DECLARE
    v_dry_run BOOLEAN := FALSE;

    PROCEDURE ensure_index(p_table VARCHAR2, p_cols VARCHAR2, p_name VARCHAR2) IS
        v_cnt NUMBER;
        v_sql VARCHAR2(500);
    BEGIN
        SELECT COUNT(*) INTO v_cnt FROM (
            SELECT LISTAGG(c.column_name, ',') WITHIN GROUP (ORDER BY c.column_position) AS cols
            FROM user_indexes i JOIN user_ind_columns c ON c.index_name = i.index_name
            WHERE i.table_name = p_table
            GROUP BY i.index_name)
        WHERE cols = p_cols OR cols LIKE p_cols || ',%';
        IF v_cnt > 0 THEN
            DBMS_OUTPUT.PUT_LINE('Bo qua: ' || p_table || '(' || p_cols || ') da co index');
            RETURN;
        END IF;

        v_sql := 'CREATE INDEX ' || p_name || ' ON ' || p_table || ' (' || p_cols || ')';
        IF v_dry_run THEN
            DBMS_OUTPUT.PUT_LINE('[DRY RUN] ' || v_sql || ' ONLINE');
            RETURN;
        END IF;
        BEGIN
            EXECUTE IMMEDIATE v_sql || ' ONLINE';
            DBMS_OUTPUT.PUT_LINE('Da tao (ONLINE): ' || p_name);
        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -439 THEN
                    EXECUTE IMMEDIATE v_sql;
                    DBMS_OUTPUT.PUT_LINE('Da tao (khong ONLINE): ' || p_name);
                ELSE
                    RAISE;
                END IF;
        END;
    END;
BEGIN
    ensure_index('VTQ_TICKET', 'EXP_PMS_PLACE_CODE,VIR_EXPORT_DATE', 'VTQ_TICKET_IDX_PLACE_DATE');
    ensure_index('VTQ_SERVICE_TICKET', 'PMS_PLACE_CODE,EXPORT_TIME', 'VTQ_SERVICE_TICKET_IDX_PLACE_TIME');
END;
/
