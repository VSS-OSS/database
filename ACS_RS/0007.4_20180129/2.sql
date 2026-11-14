--script khởi tạo dữ liệu mặc định cho hệ thống his
--có thể lỗi nếu db đã tồn tại dữ liệu rồi --> trường hợp bình thường, bỏ qua

REM INSERTING into ACS_RS.ACS_MODULE_GROUP
SET DEFINE OFF;
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('DMC','Danh mục chung');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('DVKT','Dịch vụ kỹ thuật');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('CD','Cài đặt');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('CSG','Chính sách giá');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('DTT','Dự trù Thầu');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('TC','Tổ chức');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('HTTC','Hạch toán tự chủ');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('HT','Hệ thống');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('BHYT','BHYT');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('MHC','Màn hình chờ');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('TNTT','Tai nạn thương tích');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('XN','Xét nghiệm');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('NB','Người bệnh');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('PTTT','Phẫu thuật thủ thuật');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('NXT','Nhập xuất tồn');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('TVTM','Thuốc VT Máu');
Insert into ACS_RS.ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('LT','Lĩnh trả');
