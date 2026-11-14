INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,CONFIG_CODE,branch_id) 
select 'HIS.Desktop.Plugins.ExpMestChmsCreate.OddPolicyOption','','',
'Áp dụng nghiệp vụ chặn xuất/nhập lẻ khi xuất chuyển kho theo loại thuốc/vật tư đối với kho dược: '  || CHR(13) || CHR(10) ||
'- 1: Chặn không cho phép kê số lượng lẻ trong trường hợp thuốc/vật tư không cho phép “Xuất lẻ” và kho nhập hoặc kho xuất không phải tủ trực, kho kinh doanh.'|| CHR(13) || CHR(10) ||
'- 2: Cảnh báo nếu nhập số lượng lẻ trong trường hợp thuốc/vật tư không cho phép “Xuất lẻ” và kho nhập hoặc kho xuất không phải tủ trực, kho kinh doanh.'|| CHR(13) || CHR(10) ||
'- Khác: Không áp dụng',
'HIS.Desktop.Plugins.ExpMestChmsCreate','01012', id 
from his_branch
where is_active = 1;