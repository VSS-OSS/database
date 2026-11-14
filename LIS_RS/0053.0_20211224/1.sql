INSERT INTO LIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('LIS.EXTERNAL_SYSTEM_INTEGRATION.SYNC_DAY_NUMBER', '2', 'Cấu hình khoảng ngày cho phép lấy dữ liệu để đồng bộ sang hệ thống bên ngoài' || CHR(13) || CHR(10) ||
'Vd: Nếu điền giá trị là 2 thì chỉ lấy các mẫu bệnh phẩm có thời gian trả kết quả >= Thời gian hiện tại - 2 ngày');


COMMIT;