UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình có bắt buộc nhập thông tin thầu tại màn hình nhập thuốc/vật tư hay không. ' || CHR(13) || CHR(10) || 
'- 1: Bắt buộc nhập thông tin thầu, cụ thể: ' || CHR(13) || CHR(10) || 
' + Với thuốc: Số quyết định thầu, nhóm thầu, gói thầu ' || CHR(13) || CHR(10) || 
' + Với vật tư: Số quyết định thầu, năm thầu, gói thầu ' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'- Khác 1: Không bắt buộc.'
WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.ValidBid';


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình có tự động chuyển đối tượng thanh toán từ BHYT sang viện phí nếu thuốc được kê vượt quá hạn thầu hay không ' || CHR(13) || CHR(10) || 
'- 1: Tự động chuyển ĐTTT từ BHYT sang viện phí nếu thuốc được kê vượt quá hạn thầu X ngày. Trong đó, X là giá trị được cấu hình tại key MOS.HIS_SERVICE_REQ.AUTO_CHANGE_BHYT_TO_HOSPITAL_FEE_IF_BID_EXPIRED_DATE_IS_EXCEEDED.NUMBER_OF_DAY ' || CHR(13) || CHR(10) || 
'- Khác 1: Không tự động'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.AUTO_CHANGE_BHYT_TO_HOSPITAL_FEE_IF_BID_EXPIRED_DATE_IS_EXCEEDED';


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình số lượng thuốc/vật tư. Khi nhập thuốc/vật tư, nếu số lượng còn lại của thuốc/vật tư trong thầu tương ứng nhỏ hơn hoặc bằng số lượng này thì phần mềm sẽ hiển thị cảnh báo '
WHERE KEY = 'HIS.DESKTOP.IMP_MEST_CREATE.BID_MEDI_MATE.ALERT_AMOUNT';

UPDATE HIS_CONFIG SET DESCRIPTION = '- 1: Tại chức năng nhập thuốc/vật tư, tự động check chọn "Ngoài thầu" nếu kho nhập được đánh dấu "Là kho kinh doanh" ' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'- Khác 1: Không tự động'
WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.IsAutoCheckNoBidInCaseOfBusinessStock';

COMMIT;