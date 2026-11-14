INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.HospitalizationReasonRequiredByPatientCode', '', 
'Cấu hình bắt buộc nhập lý do khám khi xử trí khám đối với các đối tượng bệnh nhân. Khai báo các mã đối tượng cách nhau bởi dấu phẩy, ví dụ 01,02. ' 
|| CHR(13) || CHR(10) || 'Bắt buộc nhập lý do khám ở màn hình xử trí khám'|| CHR(13) || CHR(10) || ' Mã đối tượng được khai báo: bắt buộc nhập' || CHR(13) || CHR(10) || ' mã đối tượng không được khai báo: không bắt buộc', '01107',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.HospitalizationReasonRequiredByPatientCode');



UPDATE HIS_CONFIG 
SET DESCRIPTION = 
'- Cấu hình địa chỉ kết nối api gửi hồ sơ đáp ứng quyết định 130 BYT' 
|| CHR(13) || CHR(10) || '- Khai báo theo dạng <địa chỉ>|<tài khoản>|<mật khẩu>|<loại XML>|<api gửi XML 130>|<api gửi XML giám định>|<api gửi check-in>'
|| CHR(13) || CHR(10) || ' + <loại XML>: Giá trị 1,2,3,4,5,6,7,8,9,10,11,13,14,15' 
|| CHR(13) || CHR(10) || ' + <api gửi XML 130>: Không khai báo sẽ mặc định là api/qd130/guiHoSoXmlQD130' 
|| CHR(13) || CHR(10) || ' + <api gửi XML giám định>: Không khai báo sẽ mặc định là api/qd130/guiDuLieuGdykQd130' 
|| CHR(13) || CHR(10) || ' + <api gửi check-in>: Không khai báo sẽ mặc định là api/qd130/checkInKcbQd4750' 
|| CHR(13) || CHR(10) || '- Ví dụ: https://daotaoegw.baohiemxahoi.gov.vn/|000000_BV|123456a@A|1,2,3,4,5,6,7,8,9,10,11|api/qd130/guiHoSoXmlQD130|api/qd130/guiDuLieuGdykQd130|api/qd130/checkInKcbQd4750' 
WHERE KEY = 'HIS.QD_130_BYT.CONNECTION_INFO';