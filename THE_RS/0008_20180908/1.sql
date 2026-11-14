--đổi tên các loại phòng, đề nghị người chạy script mở bảng THE_ROOM_TYPE và xem các id tương ứng dưới đây có đúng với loại phòng cần đổi tên hay không.
--nếu không thấy đúng thì báo lại khoakn để xử lý
UPDATE "THE_RS"."THE_ROOM_TYPE" SET ROOM_TYPE_NAME = 'Viện phí' WHERE ID = 4;
UPDATE "THE_RS"."THE_ROOM_TYPE" SET ROOM_TYPE_NAME = 'Thiết bị' WHERE ID = 3;
UPDATE "THE_RS"."THE_ROOM_TYPE" SET ROOM_TYPE_NAME = 'Kiểm soát giao dịch' WHERE ID = 2;

