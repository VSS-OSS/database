UPDATE HIS_CONFIG
SET DESCRIPTION = DESCRIPTION
|| CHR(13) || CHR(10) ||
'Từ 6 trở đi có thể bổ sung thông tin động theo dạng <keyTag>#<keyLabel>#<Value> trong đó:' || CHR(13) || CHR(10) ||
'- <keyTag> là giá trị điền vào thẻ <keyTag></keyTag> trong xml hóa đơn gốc' || CHR(13) || CHR(10) ||
'- <keyLabel> là giá trị điền vào thẻ <keyLabel></keyLabel> trong xml hóa đơn gốc' || CHR(13) || CHR(10) ||
'- <Value> là các key với giá trị tương ứng:' || CHR(13) || CHR(10) ||
'+ YOB: Năm sinh (4 ký tự năm sinh)' || CHR(13) || CHR(10) ||
'+ AGE: Tuổi (tuổi giống key trên mẫu <#FlFuncCalculateAge(<#DOB;>;tuổi;tháng tuổi;ngày tuổi;giờ tuổi)>)' || CHR(13) || CHR(10) ||
'+ TREATMENT_CODE: Mã hồ sơ điều trị' || CHR(13) || CHR(10) ||
'+ PATIENT_CODE: Mã bệnh nhân' || CHR(13) || CHR(10) ||
'+ CURRENT_ROOM_DEPARTMENT: Khoa/phòng hiện tại của hồ sơ, cùng thông tin khoa/phòng tại chức năng "Viện phí"' || CHR(13) || CHR(10) ||
'+ PATIENT_TYPE_NAME: Đối tượng bệnh nhân' || CHR(13) || CHR(10) ||
'+ TREATMENT_TYPE_NAME: Diện điều trị' || CHR(13) || CHR(10) ||
'+ IN_TIME: Thời gian vào viện' || CHR(13) || CHR(10) ||
'+ OUT_TIME: Thời gian ra viện' || CHR(13) || CHR(10) ||
'+ TAM_UNG: Tạm ứng — Số tiền người bệnh đã tạm ứng (nếu có)' || CHR(13) || CHR(10) ||
'+ MIEN_GIAM: Tiền miễn — số tiền người bệnh được miễn giảm (nếu có)' || CHR(13) || CHR(10) ||
'+ TRONG_DO (chỉ BN BHYT): chuỗi "Cùng chi trả: …, Tự trả: …"; BN khác BHYT → để trống' || CHR(13) || CHR(10) ||
'+ KH_CON_PHAI_TRA: số tiền người bệnh còn phải thanh toán sau khi đã trừ các khoản BHYT chi trả, tạm ứng, miễn giảm' || CHR(13) || CHR(10) ||
'+ KH_NHAN_LAI: số tiền bệnh viện hoàn trả cho người bệnh trong trường hợp tổng số tiền đã nộp lớn hơn tổng chi phí thực tế phát sinh' || CHR(13) || CHR(10) ||
'Nếu <Value> giá trị chưa được phần mềm cung cấp thì nội dung sẽ giữ nguyên phần giá trị do người dùng khai báo.'
WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Viettel.Metadata';

COMMIT;
