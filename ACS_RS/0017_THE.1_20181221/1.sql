INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME, ICON_LINK) VALUES ('GDTM', 'Giao dịch tiền mặt', 'tien-mat.png'); --nếu chạy trên db release thì sửa lại id cho đẹp
INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME, ICON_LINK) VALUES ('GDYT', 'Giao dịch y tế', 'y-te.png'); --nếu chạy trên db release thì sửa lại id cho đẹp
INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME, ICON_LINK) VALUES ('TKGD', 'Tài khoản giao dịch', 'tai-khoan-tien.png'); --nếu chạy trên db release thì sửa lại id cho đẹp
INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME, ICON_LINK) VALUES ('LGD', 'Lõi giao dịch.png'); --nếu chạy trên db release thì sửa lại id cho đẹp



update acs_module set module_name = 'Nộp rút tiền mặt', icon_link ='nop-rut-tien.png' where module_link = 'THE.Desktop.Plugins.TransactionMoney';
update acs_module set icon_link ='thiet-lap.png' where module_link = 'THE.Desktop.Plugins.YttUserAccount';
update acs_module set icon_link ='thiet-lap.png' where module_link = 'TMT.Desktop.Plugins.TmtUserAccount';
update acs_module set icon_link ='loi-giao-dich.png' where module_link = 'THE.Desktop.Plugins.TigTransaction';
update acs_module set icon_link ='huy-giao-dich.png' where module_link = 'THE.Desktop.Plugins.YttVoid';

update acs_module set icon_link ='pgw-log.png' where module_link = 'THE.Desktop.Plugins.PgwClientLog';
update acs_module set icon_link ='pgw-log.png' where module_link = 'THE.Desktop.Plugins.PgwPartnerLog';
update acs_module set icon_link ='loi.png' where module_link = 'THE.Desktop.Plugins.YttMissList';
update acs_module set icon_link ='y-te.png' where module_link = 'THE.Desktop.Plugins.YttSale';
update acs_module set icon_link ='kiosk.png' where module_link = 'THE.Desktop.Plugins.TheKiosk';
update acs_module set icon_link ='ket-noi.png' where module_link = 'THE.Desktop.Plugins.TosConnector';

update acs_module set module_name = 'Ki-ốt' where module_link = 'THE.Desktop.Plugins.TheKiosk';


update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GDTM') where module_link = 'THE.Desktop.Plugins.TransactionMoney';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GDTM') where module_link = 'TMT.Desktop.Plugins.TmtDeposit';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GDTM') where module_link = 'TMT.Desktop.Plugins.TmtWithDraw';


update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GDYT') where module_link = 'THE.Desktop.Plugins.YttMissList';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GDYT') where module_link = 'THE.Desktop.Plugins.YttTransfer';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GDYT') where module_link = 'THE.Desktop.Plugins.YttVoid';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GDYT') where module_link = 'THE.Desktop.Plugins.YttSale';


update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TKGD') where module_link = 'AOS.Desktop.Plugins.AosAccount';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TKGD') where module_link = 'AOS.Desktop.Plugins.AosAccountType';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TKGD') where module_link = 'THE.Desktop.Plugins.TransactionAccount';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TKGD') where module_link = 'THE.Desktop.Plugins.AosAccount';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TKGD') where module_link = 'THE.Desktop.Plugins.YttUserAccount';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TKGD') where module_link = 'TMT.Desktop.Plugins.TmtUserAccount';


update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'LGD') where module_link = 'THE.Desktop.Plugins.TigTransaction';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'LGD') where module_link = 'THE.Desktop.Plugins.PgwClientLog';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'LGD') where module_link = 'THE.Desktop.Plugins.PgwPartnerLog';

