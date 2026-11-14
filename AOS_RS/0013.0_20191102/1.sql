WHENEVER SQLERROR EXIT FAILURE

update aos_account set phone = null where length(phone) > 11;

ALTER TABLE aos_account  
MODIFY (PHONE VARCHAR2(11 BYTE) );
