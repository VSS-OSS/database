BEGIN
DBMS_SCHEDULER.set_attribute( name => '"LIS_RS"."J_INCREASE_BARCODE_TIME"', attribute => 'repeat_interval', value => 'FREQ=DAILY;BYTIME=000100');

END; 
/