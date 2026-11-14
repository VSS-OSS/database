INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SERVICE_REQ.ALLOW_DELETE_BY_SAME_REQUEST_DEPARTMENT',
       '',
       '',
       'Cho phép người làm việc cùng khoa chỉ định xóa y lệnh do người khác chỉ định (việc 55703). Áp dụng màn Danh sách y lệnh, Buồng bệnh và mọi màn gọi api/HisServiceReq/Delete.'
        || CHR(13) || CHR(10) || '1: Bật. Chỉ xóa được khi phòng đang làm việc thuộc khoa chỉ định của y lệnh, y lệnh chưa xử lý, chưa thanh toán/tạm ứng/xuất hóa đơn/chốt nợ, chưa ký số trên bệnh án điện tử (kiểm khi MOS.HAS_CONNECTION_EMR = 1; không kết nối được EMR thì chặn). Người tạo, người chỉ định, quản trị xóa như cũ.'
        || CHR(13) || CHR(10) || 'Khác 1 / rỗng: Tắt (mặc định) - chỉ người tạo, người chỉ định, quản trị được xóa như hiện tại.'
        || CHR(13) || CHR(10) || 'Chỉ bật khi Backend MOS đã cập nhật bản việc 55703 (nếu chưa: báo "Dữ liệu do người dùng khác tạo ra, không cho phép xóa", y lệnh còn nguyên).',
       '01454',
       'HIS.Desktop.Plugins.ServiceReqList,HIS.Desktop.Plugins.BedRoomPartial',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.ALLOW_DELETE_BY_SAME_REQUEST_DEPARTMENT');