UPDATE HIS_CONFIG
SET DESCRIPTION = 'Cách tính cặp số (X/Y) trên ô phòng khám màn Ki-ốt (vCong 63366).' || CHR(13) || CHR(10) ||
       'Giá trị 1: X = số lượt Đang xử lý + Hoàn thành, Y = tổng lượt chỉ định trong ngày của phòng (bỏ lượt đã xóa, không thực hiện, đơn thuốc/máu, giường, suất ăn).' || CHR(13) || CHR(10) ||
       'Để trống/giá trị khác: như cũ (X = số lượt chưa kết thúc, Y = tổng mọi lượt trong ngày).'
WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.RoomCounterOption';
COMMIT;