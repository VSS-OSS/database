declare
x number;
begin
	for i in 1..54 loop
		select CPI_UNIT_OBSERVATION_SEQ.NEXTVAL into x from dual;
	end loop;
end;