--co the se co loi
--nang ngay len version 120.1 de fix

DECLARE
  I NUMBER;
  TYPE STRLIST IS TABLE OF VARCHAR2(50);
  LISTTABLENAME STRLIST;
BEGIN
  EXECUTE IMMEDIATE 'select object_name from all_objects where object_type = ''VIEW'' and (object_name like ''V_HIS_%'' or object_name like ''D_HIS_%'') '
   BULK COLLECT INTO LISTTABLENAME;
  FOR I IN LISTTABLENAME.FIRST .. LISTTABLENAME.LAST
  LOOP
    BEGIN
      EXECUTE IMMEDIATE 'ALTER VIEW ' || LISTTABLENAME(I) || ' COMPILE ';
    EXCEPTION 
      WHEN OTHERS 
      THEN DBMS_OUTPUT.PUT_LINE(LISTTABLENAME(I));
      RAISE;
    END;
  END LOOP;
END;