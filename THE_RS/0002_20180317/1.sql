update the_room_type set room_type_name = 'Thanh toán viện phí' where id = 4;
update the_room_type set room_type_name = 'Quản trị thẻ' where id = 1;
update the_room_type set room_type_name = 'Đối soát giao dịch' where id = 2;
update the_room_type set room_type_name = 'Quản trị thiết bị' where id = 3;
delete the_room_type where id = 5;
REM INSERTING into THE_ROOM_TYPE
SET DEFINE OFF;
Insert into THE_ROOM_TYPE (ID,ROOM_TYPE_CODE,ROOM_TYPE_NAME) values (5,'05','Quản trị hệ thống');
Insert into THE_ROOM_TYPE (ID,ROOM_TYPE_CODE,ROOM_TYPE_NAME) values (6,'06','Phát hành thẻ');
Insert into THE_ROOM_TYPE (ID,ROOM_TYPE_CODE,ROOM_TYPE_NAME) values (7,'07','Ghi mã thẻ');

--------------------------------------------------------
--  File created - Saturday-March-17-2018   
--------------------------------------------------------
REM INSERTING into THE_ROOM_TYPE_MODULE
SET DEFINE OFF;
Insert into THE_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (6,'THE.Desktop.Plugins.IssueCard');
Insert into THE_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (6,'THE.Desktop.Plugins.CosPeople');
Insert into THE_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (7,'THE.Desktop.Plugins.CosCard');
Insert into THE_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (5,'THE.Desktop.Plugins.RoomAccount');
Insert into THE_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (5,'THE.Desktop.Plugins.TheRoom');
Insert into THE_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (5,'THE.Desktop.Plugins.TheDepartment');
Insert into THE_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) values (5,'THE.Desktop.Plugins.TheBranch');
