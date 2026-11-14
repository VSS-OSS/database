BEGIN
DBMS_SCHEDULER.set_attribute( name => '"HIS_RS"."J_AUTO_UPDATE_RESPONSIBLE_ROOM"', attribute => 'repeat_interval', value => 'FREQ=MINUTELY;INTERVAL=5');

END; 
/