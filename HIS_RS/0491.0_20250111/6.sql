UPDATE HIS_CONFIG SET DESCRIPTION =  
'Cấu hình sinh số lưu trữ bảng kê khi khóa BHYT'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị số lưu trữ bảng kê tại chức năng duyệt hồ sơ BHYT' || CHR(13) || CHR(10) ||
'- 2: Hiển thị số lưu trữ bảng kê tại chức năng duyệt hồ sơ BHYT và sinh số lưu trữ bảng kê khi tự động khóa BHYT theo cấu hình MOS.HIS_TREATMENT.AUTO_LOCK_AFTER_HEIN_APPROVAL' || CHR(13) || CHR(10) ||
'- Khác 1,2: Không sử dụng số lưu trữ bảng kê' 
WHERE KEY = 'MOS.HIS_TREATMENT.GENERATE_STORE_BORDEREAU_CODE_WHEN_LOCK_HEIN';

COMMIT;