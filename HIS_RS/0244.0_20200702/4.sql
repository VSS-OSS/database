WHENEVER SQLERROR EXIT FAILURE



UPDATE HIS_CONFIG SET KEY = 'HIS.Desktop.Plugins.AssignPrescription.OptionDefaultFocusMedicineTabPage',
DESCRIPTION = 'Cấu hình tự động focus tab kê đơn: ' || CHR(13) || CHR(10) || 
'1: Với đối tượng bệnh nhân không phải là BHYT và đối tượng điều trị là Khám thì tự động focus vào tab "Thuốc - vật tư mua ngoài". ' || CHR(13) || CHR(10) || 
'2: Với đối tượng bệnh nhân là Viện phí và diện điều trị là khám thì tự động focus vào tab "Thuốc - vật tư mua ngoài". ' || CHR(13) || CHR(10) || 
'Còn lại: Không tự động.'
WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.IsDefaultFocusMedicineTabPage';

UPDATE HIS_CONFIG 
SET 
DESCRIPTION = 'Cấu hình địa chỉ kết nối đến server Pacs:
- RoomCode và Address bắt buộc
- Nếu pacs vietsens thì trường port không bắt buộc
- Nếu pacs sancy thì trường port bắt buộc
[{"RoomCode":"HA1","Address":"192.168.1.37","Port":9999,"Api":":8080?studyUID=:idChiDinh"},{"RoomCode":"HA2","Address":"192.168.1.37","Port":9999,"Api":":8080?studyUID=:idChiDinh"}]'
WHERE KEY = 'MOS.PACS.ADDRESS';