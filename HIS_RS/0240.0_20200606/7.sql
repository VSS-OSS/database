WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET KEY = 'MOS.BHYT.EMERGENCY_EXAM_POLICY_OPTION',
DESCRIPTION = 'Cấu hình chính sách tính giá công khám cấp cứu.' || CHR(13) || CHR(10) || 
'- Giá trị 1: '|| CHR(13) || CHR(10) ||  
'Khi kết thúc điều trị, kiểm tra:' || CHR(13) || CHR(10) || 
'+ Nếu hồ sơ có công khám đầu tiên là khám cấp cứu và thời gian nhập viện >= 4h thì ko tính tiền công khám cấp cứu ' || CHR(13) || CHR(10) || 
'+ Nếu hồ sơ có công khám đầu tiên là không phải là khám cấp cứu HOẶC thời gian nhập viện < 4h thì vẫn tính tiền công khám cấp cứu ' || CHR(13) || CHR(10) || 
'Trong đó:' || CHR(13) || CHR(10) || 
'+ Công khám cấp cứu: được hiểu là chỉ định khám được xử lý tại phòng "cấp cứu"' || CHR(13) || CHR(10) || 
'+ Thời gian nhập viện: được tính từ thời điểm nhập viện đến khi xuất viện' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) || 
'- Giá trị 2: '|| CHR(13) || CHR(10) ||  
'Khi tiếp nhận chuyển khoa hoặc khi kết thúc điều trị, kiểm tra: '|| CHR(13) || CHR(10) ||  
'+ Nếu công khám chính là công khám cấp cứu, khoa bệnh nhân vừa rời khỏi là khoa cấp cứu, và thời gian nằm ở khoa cấp cứu >= 4h, thì không tính tiền công khám cấp cứu '|| CHR(13) || CHR(10) ||  
'+ Nếu khoa bệnh nhân vừa rời khỏi không phải là khoa cấp cứu, HOẶC thời gian nằm ở khoa cấp cứu < 4h, thì vẫn tính tiền công khám cấp cứu '|| CHR(13) || CHR(10) ||  
'Trong đó: '|| CHR(13) || CHR(10) ||  
'+ Khoa cấp cứu: Được xác định là khoa có check "Là khoa cấp cứu" trong danh mục khoa'|| CHR(13) || CHR(10) ||  
'+ Công khám cấp cứu: Được xác định là công khám được xử lý tại khoa cấp cứu '|| CHR(13) || CHR(10) ||  
'+ Thời gian nằm tại khoa được tính theo công thức: X = Thời gian ra khoa - Thời gian vào khoa '|| CHR(13) || CHR(10) ||  
'Với: '|| CHR(13) || CHR(10) ||  
'* Thời gian vào khoa là thời gian được tiếp nhận vào khoa cấp cứu '|| CHR(13) || CHR(10) ||  
'* Thời gian ra khoa được tính bằng thời gian tiếp nhận vào khoa tiếp theo (nếu BN chuyển từ khoa cấp cứu sang khoa khác), hoặc là thời gian ra viện (nếu BN đang ở khoa cấp cứu và kết thúc điều trị) ' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) || 
'- Giá trị Khác: Không xử lý (giữ nguyên giá công khám cấp cứu) '
WHERE KEY = 'MOS.BHYT.IS_APPLY_BHYT_POLICY_FOR_CLINICAL_EXAM_AND_BED_EMERGENCY';

COMMIT;