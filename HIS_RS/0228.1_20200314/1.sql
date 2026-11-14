INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.Viettel.TaxBreakdown','0','Có bổ sung thông tin thuế khi tạo hóa đơn điện tử viettel hay không.','');
update his_config set description = 'Chỉ định xét nghiệm máu cho phép chỉ định 1 hay nhiều dịch vụ xét nghiệm:
- Giá trị =1: Chỉ định 1 dịch vụ
- Giá trị khác 1: Chỉ định nhiều dịch vụ' where key = 'HIS.Desktop.Plugins.AssignServiceTestSelect';