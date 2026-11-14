WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ExpMestSale.ModuleUpdateOption', '1', 'Lựa chọn kiểu màn hình khi sửa phiếu xuất bán. 1: Sử dụng màn hình cũ. 2: Sử dụng màn hình mới', 'HIS.Desktop.Plugins.ExpMestSaleCreate,HIS.Desktop.Plugins.HisExportMestMedicine');

UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_TREATMENT.AUTO_LOCK_AFTER_FINISH_IF_HAS_NO_PATIENT_PRICE', DESCRIPTION = '1: Tự động khóa viện phí sau khi kết thúc điều trị nếu hồ sơ có số tiền bệnh nhân phải trả bằng 0. Khác 1: không tự động' WHERE KEY = 'MOS.HIS_TREATMENT.AUTO_LOCK_AFTER_FINISH_IF_HAS_NO_DEBT';