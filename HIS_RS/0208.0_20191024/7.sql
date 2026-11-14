INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2','HIS.Desktop.Plugins.CompensationCreateSelect');
--------------------------------------------------------

UPDATE HIS_CONFIG SET DESCRIPTION = 'Chọn chế độ in phiếu lĩnh thuốc gây nghiện, hướng tâm thần
- 2 : In riêng thuốc gây nghiện, thuốc hướng thần, thuốc thường, sản phẩm hỗ trợ (bao gồm TPCN và vật tư)
- 1: In tổng hợp
- 0:In riêng thuốc gây nghiện, thuốc hướng thần, thuốc thường, thực phẩm chức năng' WHERE KEY = 'CONFIG_KEY__CHE_DO_PHIEU_LINH_THUOC_GAY_NGHIEN_HUONG_TAM_THAN';
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_linkS) VALUES ('HIS.Desktop.Plugins.ImpMestCreate.AllowDuplicateDocumentNumberInTheSameSupplier','0','"1: Cho phép nhập 2 phiếu nhập cùng 1 nhà cung cấp và trùng số chứng từ"- Khi bật key cấu hình này, thì nếu người dùng nhập trùng số chứng từ vẫn sẽ cảnh báo, nếu người dùng nhấn "Đồng ý" thì vẫn cho phép nhập tiếp, nếu người dùng không đồng ý thì focus vào trường "Số chứng từ" để người dùng sửa lại','HIS.Desktop.Plugins.ImpMestCreate,HIS.Desktop.Plugins.ManuImpMestUpdate');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_linkS) VALUES ('HIS.Desktop.Plugins.ServiceExecute.PrintOption','2','Cơ chế in trả kết quả đối với các dịch vụ CĐHA/Nội soi/Siêu âm/Xquang. 1: In sử dụng biểu mẫu. 2: In trực tiếp dữ liệu do người dùng nhập ở màn hình xử lý','HIS.Desktop.Plugins.ServiceExecute');
