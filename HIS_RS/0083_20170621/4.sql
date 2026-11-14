--------------------------------------------------------
--  File created - Tuesday-June-20-2017   
--------------------------------------------------------
REM INSERTING into HIS_RS.HIS_SERVICE_TYPE
SET DEFINE OFF;
Insert into HIS_RS.HIS_SERVICE_TYPE (ID,CREATE_TIME,MODIFY_TIME,CREATOR,MODIFIER,APP_CREATOR,APP_MODIFIER,IS_ACTIVE,IS_DELETE,GROUP_CODE,SERVICE_TYPE_CODE,SERVICE_TYPE_NAME,NUM_ORDER) values (15,20170620134543,20170620134543,null,null,null,null,1,0,null,'GB','Giải phẫu bệnh lý',null);

SELECT HIS_SERVICE_TYPE_SEQ.NEXTVAL FROM DUAL;

--------------------------------------------------------
--  File created - Tuesday-June-20-2017   
--------------------------------------------------------
REM INSERTING into HIS_RS.HIS_SERVICE_REQ_TYPE
SET DEFINE OFF;
Insert into HIS_RS.HIS_SERVICE_REQ_TYPE (ID,CREATE_TIME,MODIFY_TIME,CREATOR,MODIFIER,APP_CREATOR,APP_MODIFIER,IS_ACTIVE,IS_DELETE,GROUP_CODE,SERVICE_REQ_TYPE_CODE,SERVICE_REQ_TYPE_NAME) values (13,20170620134719,20170620134719,null,null,null,null,1,0,null,'GB','Giải phẫu bệnh lý');

SELECT HIS_SERVICE_REQ_TYPE_SEQ.NEXTVAL FROM DUAL;