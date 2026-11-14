WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ChooseRoom.MustChooseWorkingShift', '0', '1: Bắt buộc chọn ca làm việc khi chọn phòng làm việc. 0: Không bắt buộc',  'HIS.Desktop.Plugins.ChooseRoom');