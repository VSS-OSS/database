WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_EXP_MEST.DONOT_ALLOW_UNEXPORT_AFTER_TREATMENT_FINISHING_IN_CASE_OF_INPATIENT', '0', '1: Không cho phép hủy thực xuất sau khi kết thúc điều trị đối với bệnh nhân điều trị nội trú', 'HIS.Desktop.Plugins.ApproveAggrExpMest,HIS.Desktop.Plugins.HisAggrExpMestList,HIS.Desktop.Plugins.AggrExpMestDetail,HIS.Desktop.Plugins.HisExportMestMedicine,HIS.Desktop.Plugins.HisExportChmsList,HIS.Desktop.Plugins.ExpMestViewDetail');

