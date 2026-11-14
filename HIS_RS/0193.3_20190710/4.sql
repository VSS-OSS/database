WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_TREATMENT.AUTO_HEIN_APPROVAL_AFTER_FEE_LOCK_OPTION', 
DESCRIPTION = 'Cấu hình các tùy chọn tự động duyệt hồ sơ BHYT. 0: Không tự động. 1: Tự động thực hiện duyệt hồ sơ BHYT sau khi khóa viện phí. 2: Chỉ tự động duyệt BHYT với diện điều trị khám hoặc ngoại trú'
WHERE KEY = 'MOS.HIS_TREATMENT.AUTO_HEIN_APPROVAL_AFTER_FEE_LOCK';