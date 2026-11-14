INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.Viettel.Metadata','','Cấu hình các keytag trường thông tin động. Các key cách nhau bởi dấu gạch đứng "|" và theo thứ tự:1.Tổng chi phí|2.Qũy BHYT thanh toán|3.Số tiền BN cùng chi trả BHYT|4.Số tiền các quỹ tài trợ, khác|5.Số tiền BN thanh toán','HIS.Desktop.Plugins.TransactionBill');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.ExportXml.XmlNumbers','','Cấu hình các xml cho phép xuất phân cách nhau bởi dấu phẩy "",""
vd: nếu khai báo 1,2,3,5 --> thì xuất ra xml1, xml2, xml3, xml5','HIS.Desktop.Plugins.ExportXmlQD4210');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.AssignService.SetRequestRoomByBedRoomWhenBeingInSurgery','0','1: Tự động điền phòng chỉ định theo buồng bệnh nhân đang nằm nếu chỉ định DVKT cùng kíp hoặc khác kíp ở màn hình xử lý PTTT','HIS.Desktop.Plugins.AssignService');
update his_config set description = 'Cấu hình mẫu chi tiết gửi hóa đơn điện tử
1: Hồ sơ viện phí không phải diện khám sẽ hiển thị 1 dòng ""Thu viện phí nhân dân"".
Hồi sơ viện phí diện khám sẽ hiển thị chi tiết dịch vụ. Hồ sơ bhyt hiển thị % BHYT và tổng hợp các loại dịch vụ không thanh toán bhyt.
2: chỉ hiển thị 1 dòng V/P.
3: chỉ hiển thị 1 dòng THANH TOÁN VIỆN PHÍ
4: hiển thị chi tiết các dịch vụ được thanh toán
Mặc định là 1.' where key = 'HIS.Desktop.Plugins.Library.ElectronicBill.Template';