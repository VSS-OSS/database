INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION, module_links) VALUES ('HIS.Desktop.Plugins.ChooseRoom.GroupRoomOption','0','Tùy chọn hiển thị phòng ở chức năng chọn phòng làm việc'  || CHR(13) || CHR(10) ||
'- 1: Hiển thị buồng bệnh gộp theo khoa. Khi chọn cấu hình này thì màn hình chọn phòng sẽ chỉ hiển thị mỗi khoa 1 buồng, và trong màn hình buồng bệnh sẽ mặc định chọn tất cả các buồng'  || CHR(13) || CHR(10) ||
'- 0: Hiển thị tất cả các phòng người dùng được gán quyền'
,'HIS.Desktop.Plugins.ChooseRoom,HIS.Desktop.Plugins.BedRoomPartial');

commit;
