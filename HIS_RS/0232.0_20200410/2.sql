WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignService.SetRequestRoomByBedRoomWhenBeingInSurgery', '0', '1: Tự động điền phòng chỉ định theo buồng bệnh nhân đang nằm nếu chỉ định DVKT cùng kíp hoặc khác kíp ở màn hình xử lý PTTT', 'HIS.Desktop.Plugins.AssignService');