INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_EXP_MEST.DISALLOW_TO_EXPORT_UNAPPROVED_USING_REQUEST', '0', 
'- 1: Chặn không cho phép thực xuất phiếu lĩnh/đơn thuốc nếu phiếu lĩnh/đơn thuốc đó có chứa hoạt chất bắt buộc duyệt trước khi sử dụng mà phiếu yêu cầu sử dụng chưa được duyệt' || CHR(13) || CHR(10) ||
'- 0: Không chặn'
, 'HIS.Desktop.Plugins.HisExportMestMedicine,HIS.Desktop.Plugins.HisAggrExpMestList,HIS.Desktop.Plugins.ExpMestViewDetail,HIS.Desktop.Plugins.AggrExpMestDetail');
COMMIT;

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_ANTIBIOTIC_REQUEST.ALLOW_TO_UPDATE_APPROVED_REQUEST', '0', 
'- 1: Cho phép sửa lại nội dung của phiếu yêu cầu sử dụng kháng sinh sau khi phiếu đã được duyệt' || CHR(13) || CHR(10) ||
'- 0: Không cho phép'
, 'HIS.Desktop.Plugins.AntibioticRequest');
COMMIT;