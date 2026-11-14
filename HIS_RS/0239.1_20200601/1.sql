WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET VALUE = VALUE || 'HIS.Desktop.Plugins.HisExportMestMedicine,HIS.Desktop.Plugins.HisImportMestMedicine,HIS.Desktop.Plugins.AggrImpMestList,HIS.Desktop.Plugins.HisAggrExpMestList,HIS.Desktop.Plugins.HisExportChmsList' WHERE KEY = 'HIS.Desktop.ApplyRestoreLayout.ModuleLinks';

COMMIT;