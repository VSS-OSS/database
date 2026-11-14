declare
  i number;
  K NUMBER;
  maxid number;
begin
  select max(id) into maxid from HIS_ACTIVE_INGR_BHYT;
  FOR i IN 1..maxid LOOP
    select HIS_ACTIVE_INGR_BHYT_SEQ.NEXTVAL into K FROM DUAL;
  END LOOP;
end;