INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) SELECT 'MOS.HIS_SERVICE_REQ.DO_NOT_ALLOW_TO_EDIT_IF_PAID','0',
('- 1: Không cho phép sửa chỉ định trong trường hợp chỉ định có dịch vụ đã được tạm ứng/thanh toán (và chưa bị hoàn ứng hoặc bị hủy)'|| CHR(13) || CHR(10) || 
'- Khác 1: Không chặn. (chỉ chặn trong trường hợp người dùng sửa chỉ định để xóa dịch vụ đã được tạm ứng/thanh toán)'),'HIS.Desktop.Plugins.AssignServiceEdit'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.DO_NOT_ALLOW_TO_EDIT_IF_PAID');

commit;