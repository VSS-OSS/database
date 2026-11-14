BEGIN
DBMS_SCHEDULER.set_attribute( name => '"LIS_RS"."J_INCREASE_BARCODE_TIME"', 
attribute => 'repeat_interval', 
value => 'FREQ=DAILY;BYHOUR=23;BYMINUTE=59;BYDAY=MON,TUE,WED,THU,FRI,SAT,SUN');
END;