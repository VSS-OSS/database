declare
x number;
begin
	for i in 1..60 loop
		select CPI_UNIT_SEQ.NEXTVAL into x from dual;
	end loop;
end;