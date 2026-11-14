DECLARE
    v_max_name_len PLS_INTEGER := 30;

    PROCEDURE init_max_name_len IS
    BEGIN
        EXECUTE IMMEDIATE 'SELECT ora_max_name_len_supported FROM DUAL'
            INTO v_max_name_len;
    EXCEPTION
        WHEN OTHERS THEN
            v_max_name_len := 30;
    END init_max_name_len;

    FUNCTION next_free_name(p_base IN VARCHAR2) RETURN VARCHAR2 IS
        v_name  VARCHAR2(128);
        v_count PLS_INTEGER;
    BEGIN
        FOR i IN 1 .. 99 LOOP
            v_name := p_base || '_INDEX' || i;

            SELECT COUNT(*)
              INTO v_count
              FROM user_objects
             WHERE object_name = v_name;

            IF v_count = 0 THEN
                RETURN v_name;
            END IF;
        END LOOP;

        RAISE_APPLICATION_ERROR(-20001,
            'Da dung het ten tu ' || p_base || '_INDEX1 den ' || p_base || '_INDEX99');
    END next_free_name;

    PROCEDURE create_index(p_base       IN VARCHAR2,
                           p_base_short IN VARCHAR2,
                           p_table      IN VARCHAR2,
                           p_columns    IN VARCHAR2) IS
        v_base VARCHAR2(128);
        v_name VARCHAR2(128);
    BEGIN
        v_base := p_base;
        IF LENGTH(v_base) + 8 > v_max_name_len THEN
            v_base := p_base_short;
        END IF;

        v_name := next_free_name(v_base);

        EXECUTE IMMEDIATE 'CREATE INDEX ' || v_name
                          || ' ON ' || p_table || ' (' || p_columns || ')';

        DBMS_OUTPUT.PUT_LINE('CREATED : ' || v_name
                             || ' ON ' || p_table || ' (' || p_columns || ')');
    END create_index;
BEGIN
    init_max_name_len();
    DBMS_OUTPUT.PUT_LINE('Gioi han do dai ten object: ' || v_max_name_len);

    DECLARE
        v_count PLS_INTEGER;
    BEGIN
        SELECT COUNT(*)
          INTO v_count
          FROM user_ind_columns a
         WHERE a.table_name = 'LIS_MACHINE_RESULT'
           AND a.column_name = 'BARCODE'
           AND a.column_position = 1
           AND EXISTS (SELECT 1
                         FROM user_ind_columns b
                        WHERE b.index_name = a.index_name
                          AND b.column_name = 'CREATE_TIME'
                          AND b.column_position = 2);

        IF v_count = 0 THEN
            create_index('LIS_MACHINE_RESULT', 'LIS_MACHINE_RES',
                         'LIS_MACHINE_RESULT', 'BARCODE, CREATE_TIME');
        ELSE
            DBMS_OUTPUT.PUT_LINE('EXISTS  : LIS_MACHINE_RESULT (BARCODE, CREATE_TIME)');
        END IF;
    END;

    DECLARE
        v_count PLS_INTEGER;
    BEGIN
        SELECT COUNT(*)
          INTO v_count
          FROM user_ind_columns a
         WHERE a.table_name = 'LIS_MACHINE_RESULT'
           AND a.column_name = 'SERVICE_REQ_CODE'
           AND a.column_position = 1;

        IF v_count = 0 THEN
            create_index('LIS_MACHINE_RESULT', 'LIS_MACHINE_RES',
                         'LIS_MACHINE_RESULT', 'SERVICE_REQ_CODE');
        ELSE
            DBMS_OUTPUT.PUT_LINE('EXISTS  : LIS_MACHINE_RESULT (SERVICE_REQ_CODE)');
        END IF;
    END;

    DECLARE
        v_count PLS_INTEGER;
    BEGIN
        SELECT COUNT(*)
          INTO v_count
          FROM user_ind_columns a
         WHERE a.table_name = 'LIS_MACHINE_INDEX_RESULT'
           AND a.column_name = 'MACHINE_RESULT_ID'
           AND a.column_position = 1;

        IF v_count = 0 THEN
            create_index('LIS_MACHINE_INDEX_RESULT', 'LIS_MACHINE_INDEX_RES',
                         'LIS_MACHINE_INDEX_RESULT', 'MACHINE_RESULT_ID');
        ELSE
            DBMS_OUTPUT.PUT_LINE('EXISTS  : LIS_MACHINE_INDEX_RESULT (MACHINE_RESULT_ID)');
        END IF;
    END;
END;
/