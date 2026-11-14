WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Có mặc định chọn "Tờ điều trị" ở màn hình kê đơn/chỉ định hay ko' || CHR(13) || CHR(10) ||
'- 1: Có' || CHR(13) || CHR(10) ||
'- 0: Không'
WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.IsDefaultTracking';

INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION) VALUES('MOS.HIS_MEDI_STOCK_PERIOD.AUTO_CREATE_OPTION','0','Tùy chọn tự động chốt kỳ:'|| CHR(13) || CHR(10) || 
'0 - Không tư động.'|| CHR(13) || CHR(10) || 
'1 - Tự động chốt kỳ hàng tháng (Ngày 1 tháng n + 1 sẽ chốt kỳ cho tháng n).' || CHR(13) || CHR(10) || 
'Mặc định 0');

INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES('HIS.DESKTOP.HIS_BED_MAP.SHOW_INFO_OPTION','0','Tùy chọn hiển thị thông tin sơ đồ giường: '|| CHR(13) || CHR(10) || 
'1 - Hiển thị số lượng (Nằm đơn: 1, Nằm gép: 0). '|| CHR(13) || CHR(10) || 
'0 - Hiển thì tên các bệnh nhân nằm. ' || CHR(13) || CHR(10) || 
'Mặc định 0.','HIS.Desktop.Plugins.BedMapView');

INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK) VALUES(4,'HIS.Desktop.Plugins.HisBedMapping');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình địa chỉ và tài khoản liên thông cổng dược quốc gia. Dữ liệu cấu hình theo định dạng sau: ' || CHR(13) || CHR(10) ||
' {"Address":"https://daotao.duocquocgia.com.vn","Loginname":"admin_01820","Password":"123456a"}'
WHERE KEY = 'HIS.Desktop.Plugins.ContactDrugstore__Address_Connect_DuocQuocGia';

DELETE FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionPK.BhytServiceColorCode';

INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES('HIS.Desktop.Plugins.AssignPrescriptionPK.AmountDecimalNumber','2','Cấu hình số chữ số sau phần thập phân cho phép khi kê số lượng thuốc/vật tư ở màn hình kê đơn'|| CHR(13) || CHR(10) || 
'Lưu ý: BHYT chỉ cho phép kê thuốc lẻ 3 chữ số sau phần thập phân, kê vật tư lẻ 2 chữ số sau phần thập phân. Vì vậy, nếu cấu hình vượt quá số này, thì cần hướng dẫn người dùng trong trường hợp kê lẻ quá giới hạn của BHYT thì thuốc/vật tư phải là hao phí hoặc viện phí để không đẩy lên cổng BHYT',
'HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES('MOS.HIS_SERE_SERV.IS_APPLY_BHYT_EXAM_POLICY_FOR_NON_BHYT','0','Cấu hình cho phép áp dụng chính sách tính giá công khám của các đối tượng không phải BHYT tương tự như chính sách tính giá của BHYT hay không.'|| CHR(13) || CHR(10) || 
'- 1: Có áp dụng'|| CHR(13) || CHR(10) || 
'- Khác 1: Không áp dụng'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'Lưu ý: trừ chính sách "chỉ tính giá 1 công khám khi BN vào nội trú", còn lại sẽ áp dụng các chính sách tương tự như BHYT, cụ thể:'|| CHR(13) || CHR(10) || 
'- Công khám thứ 2 trở đi, nếu khác chuyên khoa sẽ tính giá 30%, tổng giá tất cả các công khám không vượt quá 2 lần công khám đầu tiên.'|| CHR(13) || CHR(10) || 
'- Công khám thứ 2 nếu cùng chuyên khoa với công khám trước đấy thì sẽ tính 0đ'|| CHR(13) || CHR(10) || 
'- Nếu cùng ngày, BN đi khám buổi sáng, đến buổi chiều BN cũng đến khám (tạo hồ sơ điều trị khác), thì công khám buổi chiều vẫn được tính là khám lần 2 và tính theo công thức trên.'|| CHR(13) || CHR(10) || 
'- Công khám cấp cứu, nếu thời gian BN nhập viện quá 4h thì sẽ tính 0đ.',
'HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.ExamServiceReqExecute');

COMMIT;