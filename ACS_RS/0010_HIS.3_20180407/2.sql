delete from acs_module_role where role_id = (select id from acs_role where role_code = 'QTHT');
update acs_role set is_full = 1 where role_code = 'QTHT';
insert into acs_application_role (application_id,role_id) values ((select id from acs_application where application_code = 'HIS')
,(select id from acs_role where role_code = 'QTHT'));