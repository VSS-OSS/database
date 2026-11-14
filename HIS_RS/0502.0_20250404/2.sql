UPDATE HIS_CONFIG SET DESCRIPTION = '- Cấu hình phòng xét nghiệm và địa chỉ hệ thống xét nghiệm. Giá trị khai báo có dạng:'|| CHR(13) || CHR(10) ||
'[{"RoomCode":"P168","Url":"http://192.168.1.201:98/","Version":2},...]' || CHR(13) || CHR(10) ||
'- Trong đó:' || CHR(13) || CHR(10) ||
'   + RoomCode: Mã phòng xử lý' || CHR(13) || CHR(10) ||
'   + Url: địa chỉ' || CHR(13) || CHR(10) ||
'   + Version:' || CHR(13) || CHR(10) ||
'       * 1: Sử dụng api LisReceiver/web/UpdatePatientInfo cập nhật từng y lệnh' || CHR(13) || CHR(10) ||
'       * 2: Sử dụng api api/HISIntergrate/PatientInfo cập nhật 1 bệnh nhân'
WHERE KEY = 'MOS.LIS.ADDRESS';
COMMIT;


UPDATE HIS_CONFIG SET DEFAULT_VALUE = 'https://vcong.vn/ords/r/vplus/gate/huong-dan-tao-yeu-cau-xu-ly-viec-tu-his'
WHERE KEY = 'HIS.VCong.TutorialLink';
COMMIT;