INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.ApprovaleDebateList.IsNotGroupByTreatment',
       '0',
       '0',
       'Danh sách duyệt hội chẩn.' || CHR(13) || CHR(10) ||
       '- 1: Không nhóm theo hồ sơ, cột Mã điều trị nằm ngay sau Mã bệnh nhân.' || CHR(13) || CHR(10) ||
       '- Khác 1: Nhóm theo mã điều trị như hiện tại.',
       '01546',
       'HIS.Desktop.Plugins.ApprovaleDebateList',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ApprovaleDebateList.IsNotGroupByTreatment')
/
COMMIT
/