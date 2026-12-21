-- Dong bo tu SVN Database HIS_RS/0618.0_20261114/50.sql (r13169, nampp, Nov 19)
-- Viec 55639 (khainq, FE 89326b1d6 29/08/2026): man Xu ly kham kiem tra to dieu tri trong ngay truoc khi chi dinh/ke don.
-- Code doc key 'HIS.Desktop__ValidCheckTrackingOfDay' (dung nguyen ten trong code) nhung chua co dong HIS_CONFIG nao -> vien khong bat duoc.
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop__ValidCheckTrackingOfDay',
       '',
       '',
       'Kiểm tra tờ điều trị trong ngày ở màn Xử lý khám khi bấm Chỉ định dịch vụ, Kê đơn, Kê đơn YHCT, Tủ trực, Chỉ định máu (hồ sơ không phải diện Khám).' || CHR(13) || CHR(10) ||
       'Nếu trong ngày chưa có tờ điều trị, hỏi "Bệnh nhân trong ngày chưa được tạo tờ điều trị, Bạn có muốn tạo tờ điều trị hay không?"; chọn Có thì mở màn Tạo tờ điều trị.' || CHR(13) || CHR(10) ||
       'Giá trị 1: chọn Không thì vẫn cho làm tiếp.' || CHR(13) || CHR(10) ||
       'Giá trị 0: chọn Không thì dừng, không cho làm tiếp.' || CHR(13) || CHR(10) ||
       'Để trống/giá trị khác: không kiểm tra.',
       '01515',
       'HIS.Desktop.Plugins.ExamServiceReqExecute',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop__ValidCheckTrackingOfDay');
COMMIT;
