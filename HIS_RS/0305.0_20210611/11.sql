UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình quản lý lẻ đối với Vật tư ' || CHR(13) || CHR(10) || 
'- 1: Không quản lý phần lẻ (phần lẻ coi như hao phí). ' || CHR(13) || CHR(10) || 
'- 2: Có quản lý phần lẻ thông qua kho vật tư lẻ. Trong trường hợp lĩnh/trả vật tư bị lẻ thì phần lẻ (trong trường hợp trả) hoặc phần bù thêm (trong trường hợp lĩnh) sẽ được chuyển vào kho lẻ này. Trong trường hợp này, khoa yêu cầu cần phải cấu hình kho vật tư lẻ.'  || CHR(13) || CHR(10) || 
'- 3: Phần bù lẻ chia đều cho các bệnh nhân có kê số lượng lẻ. Cụ thể: khi tổng hợp phiếu lĩnh, nếu có vật tư lẻ, thì phần bù thêm sẽ chia đều cho các bệnh nhân. Số lượng bù thêm này sẽ có đối tượng thanh toán là "Viện phí" và không hiển thị trên XML hay tờ điều trị' || CHR(13) || CHR(10) || 
'- 4: Phần bù lẻ sẽ gán cho bệnh nhân cuối cùng có kê số lượng lẻ trong danh sách. Số lượng bù thêm này sẽ có đối tượng thanh toán như phần kê lẻ nhưng không hiển thị trên XML hay tờ điều trị'
WHERE KEY = 'MOS.HIS_MEDI_STOCK.ODD_MATERIAL_MANAGEMENT_OPTION';


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình quản lý lẻ đối với Thuốc ' || CHR(13) || CHR(10) || 
'- 1: Không quản lý phần lẻ (phần lẻ coi như hao phí). ' || CHR(13) || CHR(10) || 
'- 2: Có quản lý phần lẻ thông qua kho thuốc lẻ. Trong trường hợp lĩnh/trả vật tư bị lẻ thì phần lẻ (trong trường hợp trả) hoặc phần bù thêm (trong trường hợp lĩnh) sẽ được chuyển vào kho lẻ này. Trong trường hợp này, khoa yêu cầu cần phải cấu hình kho thuốc lẻ.'  || CHR(13) || CHR(10) || 
'- 3: Phần bù lẻ chia đều cho các bệnh nhân có kê số lượng lẻ. Cụ thể: khi tổng hợp phiếu lĩnh, nếu có thuốc lẻ, thì phần bù thêm sẽ chia đều cho các bệnh nhân. Số lượng bù thêm này sẽ có đối tượng thanh toán là "Viện phí" và không hiển thị trên XML hay tờ điều trị' || CHR(13) || CHR(10) || 
'- 4: Phần bù lẻ sẽ gán cho bệnh nhân cuối cùng có kê số lượng lẻ trong danh sách. Số lượng bù thêm này sẽ có đối tượng thanh toán như phần kê lẻ nhưng không hiển thị trên XML hay tờ điều trị'
WHERE KEY = 'MOS.HIS_MEDI_STOCK.ODD_MEDICINE_MANAGEMENT_OPTION';

COMMIT;