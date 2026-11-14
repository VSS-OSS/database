update his_config set description = 'Cấu hình địa chỉ kết nối đến server Pacs:
- RoomCode và Address bắt buộc
- Nếu pacs vietsens thì trường port không bắt buộc
- Nếu pacs sancy thì trường port bắt buộc
[{"RoomCode":"HA1","Address":"192.168.1.37","Port":9999},{"RoomCode":"HA2","Address":"192.168.1.37","Port":9999}]' where key = 'MOS.PACS.ADDRESS';
update his_config set description = 'Trạng thái trường người chỉ định trong màn hình chỉ định dịch vụ, kê đơn và sửa thông tin chung ở danh sách y lệnh
- Giá trị 1: Enable cho phép sửa
- Giá trị 0 hoăc không khai báo key cấu hình: Disable không cho sửa' where key = 'HIS.Desktop.Plugins.AssignConfig.ShowRequestUser';