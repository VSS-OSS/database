--menu- phòng
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.BaseCompensationCreate');
--------------------------------------------------------
--key cấu hình hệ thống
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.SYNC_MPI.MPI_BASE_URI','','Cấu hình địa chỉ server MPI định danh y tế.Mẫu cấu hình:{"MpiUrl":"","AcsUrl":"","LoginName":"","Password":""}');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('CONFIG_KEY__IS_USE_MPI_SYNC','0','Cấu hình đồng bộ dữ liệu hệ thống định danh y tế.Giá trị:1: Đồng bộ. Khác 1: không đồng bộ');