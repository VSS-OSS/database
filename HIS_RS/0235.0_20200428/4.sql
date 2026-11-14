WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình mẫu chi tiết gửi hóa đơn điện tử:' || CHR(13) || CHR(10) ||
'1: Hồ sơ viện phí không phải diện khám sẽ hiển thị 1 dòng "Thu viện phí nhân dân". Hồi sơ viện phí diện khám sẽ hiển thị chi tiết dịch vụ. Hồ sơ bhyt hiển thị % BHYT và tổng hợp các loại dịch vụ không thanh toán bhyt.' || CHR(13) || CHR(10) ||
'2: chỉ hiển thị 1 dòng V/P.' || CHR(13) || CHR(10) ||
'3: chỉ hiển thị 1 dòng THANH TOÁN VIỆN PHÍ.' || CHR(13) || CHR(10) ||
'4: hiển thị chi tiết các dịch vụ được thanh toán.' || CHR(13) || CHR(10) ||
'5: Các dịch vụ có đối tượng thanh toán BHYT thì gộp lại 1 dòng. Các dịch vụ có đối tượng thanh toán khác BHYT thì hiển thị chi tiết từng dịch vụ.' || CHR(13) || CHR(10) ||
'Mặc định là 1.' WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Template';


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình định dạng sinh mã lưu trữ.' || CHR(13) || CHR(10) ||
'1: Mã lưu trữ có dạng: XXXXXX/YY. Trong đó: X: số tự tăng; Y: 2 chữ số cuối của năm. Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục). ' || CHR(13) || CHR(10) ||
' 2: Mã lưu trữ có dạng PYYXXXXXX. Trong đó: P: mã đối tượng bệnh nhân; Y: 2 chữ số cuối của năm; X: số tự tăng. ' || CHR(13) || CHR(10) ||
' 3: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó: ' || CHR(13) || CHR(10) ||
' KKKKK: Mã khoa kết thúc điều trị (Tối đa 5 kí tự). ' || CHR(13) || CHR(10) ||
' TTTTT: Thứ tự lưu trữ của hồ sơ đó của khoa(Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ). ' || CHR(13) || CHR(10) ||
' YY: Năm lưu trữ. ' || CHR(13) || CHR(10) ||
' 4: Mã lưu trữ có dạng KKKKKTTTTT/YY. trong đó: ' || CHR(13) || CHR(10) ||
' KKKKK: Mã kho lưu trữ (Tối đa 5 kí tự). ' || CHR(13) || CHR(10) ||
' TTTTT: Thứ tự lưu trữ của hồ sơ đó của kho (Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ). ' || CHR(13) || CHR(10) ||
' YY: Năm lưu trữ. ' || CHR(13) || CHR(10) ||
' 5: Mã lưu trữ có dạng KKKKK/TTTTT/YY. trong đó: ' || CHR(13) || CHR(10) ||
' KKKKK: Mã kho lưu trữ (Tối đa 5 kí tự). ' || CHR(13) || CHR(10) ||
' TTTTT: Thứ tự lưu trữ của hồ sơ đó của kho (Trong trường hợp có 1 hồ sơ được lấy đi, hồ sơ mới được lưu vào sẽ chiếm chỗ của hồ sơ cũ). ' || CHR(13) || CHR(10) ||
' YY: Năm lưu trữ. ' || CHR(13) || CHR(10) ||
' Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới ' || CHR(13) || CHR(10) ||
' 6: Mã lưu trữ có dạng KKKKKYY-TTTT. trong đó: ' || CHR(13) || CHR(10) ||
' KKKKK: Mã kho lưu trữ (Tối đa 5 kí tự). ' || CHR(13) || CHR(10) ||
' TTTT: Thứ tự lưu trữ của hồ sơ đó của kho. Nếu hồ sơ bị hủy lưu trữ thì số lưu trữ sẽ bị mất và không được cấp lại cho hồ sơ khác (dải số lưu trữ sẽ không liên tục). ' || CHR(13) || CHR(10) ||
' YY: Năm lưu trữ. ' || CHR(13) || CHR(10) ||
' Tùy chọn này chỉ áp dụng với chức năng Tủ bệnh án mới' 
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION';

--Migrate lai cau hinh cua vien Tim
UPDATE HIS_CONFIG SET VALUE = '6' WHERE  KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '01919');

--Migrate lai cau hinh cua vien DK nghe an
UPDATE HIS_CONFIG SET VALUE = '5' WHERE  KEY = 'MOS.HIS_TREATMENT.STORE_CODE_OPTION' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '40001');

COMMIT;