UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình thông tin hiển thị mã bác sĩ của dịch vụ khám thêm trong xml3'  || CHR(13) || CHR(10) ||
'- 1: Hiển thị đối với dịch vụ khám không phải khám chính BS chỉ định;BS thực hiện'  || CHR(13) || CHR(10) ||
'- 2: Tất cả dịch vụ kỹ thuật không có kip sẽ hiển thị thông tin BS chỉ định;BS thực hiện' || CHR(13) || CHR(10) ||
'- 3: Công khám chính, vật tư, giường sẽ chỉ lấy thông tin mã mã bác sĩ của 1 người, ưu tiên theo người xử lý đối với khám và ưu tiên theo người chỉ định đối với vật tư và giường. Các dịch vụ khác sẽ hiển thị cả mã bác sĩ chỉ định và thực hiện hoặc là kíp thực hiện nếu có'
WHERE KEY = 'XML.EXPORT.4210.XML3.MA_BAC_SI_EXAM_OPTION';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình xử lý khám bắt buộc nhập lý do khám mới cho kê đơn phòng khám hay không.'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập ' || CHR(13) || CHR(10) ||
'- 0: Không bắt buộc' 
WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.HospitalizationReasonRequired';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Có bắt buộc nhập lý do hoàn ứng ở các chức năng hoàn ứng không?'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập ' || CHR(13) || CHR(10) ||
'- 0: Không bắt buộc' 
WHERE KEY = 'HIS.Desktop.Plugins.Repay.Is_Required_Repay_Reason';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn cho phép mặc định check vào checkbox "Tôi chỉ định" trong chức năng "Tạo/Sửa tờ điều trị" hay không' || CHR(13) || CHR(10) ||
'- 1: Mặc định check vào checkbox "Tôi chỉ định"'|| CHR(13) || CHR(10) ||
'- Khác 1: Không mặc định check.'
WHERE KEY = 'HIS.Desktop.Plugins.TrackingCreate.IsMineCheckedByDefault';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình có truyền bổ sung mã điều trị sau tên khách hàng lên hóa đơn điện tử hay không' || CHR(13) || CHR(10) ||
'- 1: Bổ sung mã điều trị sau tên khách hàng' || CHR(13) || CHR(10) ||
'- Khác 1: Chỉ hiển thị tên'
WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.IsViewTreatmentCode';