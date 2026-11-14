INSERT INTO "ACS_RS"."ACS_ROLE" (ROLE_CODE, ROLE_NAME) VALUES ('KEHOACH', 'Kế hoạch tổng hợp');

insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'TIEPDON'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'KHAM'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'NOITRU'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'CLS'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'KHOTONG'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'DDUONG'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'KHOLE'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'NHATHUOC'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'THUNGAN'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'BHYT'),((select id from acs_role where role_code = 'KEHOACH')));
insert into acs_role_base (ROLE_BASE_ID,ROLE_ID) values ((select id from acs_role where role_code = 'TRAM'),((select id from acs_role where role_code = 'KEHOACH')));

insert into ACS_APPLICATION_ROLE (APPLICATION_ID,ROLE_ID) values ((select id from ACS_APPLICATION where APPLICATION_CODE = 'HIS'),((select id from acs_role where role_code = 'KEHOACH')));