--CAC LOI UNIQUE CONSTRAINT NEU CO BO QUA

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignService.IsAllowingChooseServiceWhichInAttachments', '0', '1: Cho phép chỉ định dịch vụ trùng với 1 dịch vụ đi kèm với 1 dịch vụ đã chọn trước đó. 0: Không cho phép', 'HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Camera.IsSavingInLocal', '0', '1: Luôn lưu lại ảnh chụp tại thư mục His.Desktop\Img\Camera. 0: Không lưu lại', 'HIS.Desktop.Plugins.ServiceExecute,HIS.Desktop.Plugins.Camera');

UPDATE HIS_CONFIG SET DESCRIPTION = '1: Khi nhấn "Lưu in" (ở màn hình Chỉ định DVKT), nút "In y lệnh" (ở màn hình Hồ sơ điều trị), nút "Phiếu in tổng hợp" (ở màn hình Danh sách y lệnh) thì in mẫu gộp các phiếu (Mps000340). 0: In tách ra các mps độc lập', MODULE_LINKS = ',HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.ServiceReqList,HIS.Desktop.Plugins.TreatmentList,HIS.Desktop.Plugins.ServiceReqList' WHERE KEY = 'HIS.Desktop.Plugins.Library.PrintServiceReq.Mps.PrintGroup_340';

INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION, MODULE_LINKS) VALUES ('HIS.HIS_MEDI_STOCK.IS_JOIN_NAME_WITH_CONCENTRA','0', 'Có nối tên thuốc với hàm lượng hiển thị trên các chức năng hay không. 1 - Có, 0 - Không', 'HIS.Desktop.Plugins.ExpMestViewDetail,HIS.Desktop.Plugins.ExpMestSaleCreate,HIS.Desktop.Plugins.ExpMestDetailBCS,HIS.Desktop.Plugins.ImpMestViewDetail');