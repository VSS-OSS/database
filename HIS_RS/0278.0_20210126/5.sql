UPDATE HIS_CONFIG SET VALUE = VALUE || ',HIS.Desktop.Plugins.AssignService'
WHERE KEY = 'HIS.Desktop.ApplyRestoreLayout.ModuleLinks' AND VALUE NOT LIKE '%HIS.Desktop.Plugins.AssignService%';

commit;