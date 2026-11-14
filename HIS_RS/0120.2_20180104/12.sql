declare
  procedure run(p_sql varchar2) as
  begin
    execute immediate p_sql;
  end;
begin		
 run('rename "D_SERE_SERV_2" to D_HIS_SERE_SERV_2');
 run('alter view  "HIS_RS".D_HIS_SERE_SERV_2 compile');
end;