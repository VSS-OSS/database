INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Library.PrintServiceReq.GroupByDepartment', null, 'Tùy chọn in phiếu chỉ định xét nghiệm gom nhóm theo khoa thực hiện'|| CHR(13) || CHR(10) ||
'- 1: Gom nhóm' || CHR(13) || CHR(10) ||
'- Khác 1: Không gom nhóm.'
, ',HIS.Desktop.Plugins.ServiceReqList,HIS.Desktop.Plugins.AssignService');

COMMIT;