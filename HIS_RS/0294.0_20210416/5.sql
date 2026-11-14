delete from his_room_type_module where module_link = 'HIS.Desktop.Plugins.HisMediRecordType';

insert into his_room_type_module (room_type_id, module_link) 
select 1, 'HIS.Desktop.Plugins.ExpMestAggrExam' from dual 
where not exists (select 1 from his_room_type_module where room_type_id = 1 and module_link = 'HIS.Desktop.Plugins.ExpMestAggrExam');

insert into his_room_type_module (room_type_id, module_link) 
select 1, 'HIS.Desktop.Plugins.VaccinationExam' from dual 
where not exists (select 1 from his_room_type_module where room_type_id = 1 and module_link = 'HIS.Desktop.Plugins.VaccinationExam');

commit;