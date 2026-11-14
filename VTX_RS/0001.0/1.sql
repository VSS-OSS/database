
CREATE SMALLFILE TABLESPACE "VTX_RS"
 DATAFILE
 'VTX_RS' SIZE 100M AUTOEXTEND ON NEXT 100M
 LOGGING
 DEFAULT NOCOMPRESS
 ONLINE
 EXTENT MANAGEMENT LOCAL AUTOALLOCATE
 SEGMENT SPACE MANAGEMENT AUTO;
 
create user "VTX_RS" identified by VTX_RS profile "DEFAULT" account unlock default tablespace  "VTX_RS" temporary tablespace "TEMP";
        
grant "RAW_SCHEMA_ROLE" to "VTX_RS";
grant UNLIMITED TABLESPACE to "VTX_RS";
grant execute on dbms_crypto to vtx_rs;