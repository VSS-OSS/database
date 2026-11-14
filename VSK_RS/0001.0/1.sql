
CREATE SMALLFILE TABLESPACE "VSK_RS"
 DATAFILE
 'VSK_RS' SIZE 100M AUTOEXTEND ON NEXT 100M
 LOGGING
 DEFAULT NOCOMPRESS
 ONLINE
 EXTENT MANAGEMENT LOCAL AUTOALLOCATE
 SEGMENT SPACE MANAGEMENT AUTO;
 
create user "VSK_RS" identified by VSK_RS profile "DEFAULT" account unlock default tablespace  "VSK_RS" temporary tablespace "TEMP";
        
grant "RAW_SCHEMA_ROLE" to "VSK_RS";
grant UNLIMITED TABLESPACE to "VSK_RS";
grant execute on dbms_crypto to vsk_rs;