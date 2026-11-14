BEGIN

DBMS_SCHEDULER.disable(name=>'"LIS_RS"."J_INCREASE_BARCODE_TIME"', force => TRUE);
END; 
/