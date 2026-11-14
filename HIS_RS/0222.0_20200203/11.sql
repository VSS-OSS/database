WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn cảnh báo vượt số lượng khám BHYT trong ngày. 0: Không kiểm tra. 1: Kiểm tra và hiển thị thông báo (nhưng vẫn cho xử lý tiếp) nếu vượt quá số lượng khai báo. 2: Kiểm tra và chặn nếu vượt quá số lượng khai báo' WHERE KEY = 'HIS.Desktop.WarningOverExamBhyt';