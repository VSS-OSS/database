declare
  v_seq number;
begin
	for i IN 1 .. 351 loop
  select his_active_ingredient_seq.nextval into v_seq from dual;
  end loop;
end;