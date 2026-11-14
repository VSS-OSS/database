UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình sinh số lưu trữ bảng kê khi khóa bảo hiểm.' || CHR(13) || CHR(10) ||
' - 1: Hiển thị số lưu trữ bảng kê tại chức năng duyệt hồ sơ BHYT' || CHR(13) || CHR(10) ||
' - Khác 1: Không hiển thị'
WHERE KEY = 'MOS.HIS_TREATMENT.GENERATE_STORE_BORDEREAU_CODE_WHEN_LOCK_HEIN';
COMMIT;