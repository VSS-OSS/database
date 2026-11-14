INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_EXP_MEST.MANAGE_PATIENT_IN_SALE','0',('Cấu hình có quản lý bệnh nhân vãng lai khi xuất bán hay không'|| CHR(13) || CHR(10) ||
'- 1: Có quản lý. Sẽ thực hiện cấp mã bệnh nhân cho các người mua vãng lai'|| CHR(13) || CHR(10) ||
'- 0: Không quản lý'
),'HIS.Desktop.Plugins.ExpMestSaleCreate');

commit;
