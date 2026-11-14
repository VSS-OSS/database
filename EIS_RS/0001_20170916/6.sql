declare
x number;
begin
FOR j IN 1..46 LOOP
    select eis_param_seq.nextval into x from dual;
  END LOOP;
END;