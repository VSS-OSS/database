--Scrip này sẽ bị lỗi nếu chưa có account QCU_RS
BEGIN
    FOR item IN (SELECT * FROM user_tables)
    LOOP
        EXECUTE IMMEDIATE 'GRANT SELECT ON ' || item.table_name || ' TO QCU_RS';
    END LOOP;
    FOR item IN (SELECT * FROM user_views)
    LOOP
        EXECUTE IMMEDIATE 'GRANT SELECT ON ' || item.view_name || ' TO QCU_RS';
    END LOOP;
END;