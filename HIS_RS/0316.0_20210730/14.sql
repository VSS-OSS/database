INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.IntegrateAssignPrescription.Option', null, 'Cấu hình bật tắt có khởi tạo service để tích hợp form kê đơn cho bên tích hợp (Vỏ bệnh án).'|| CHR(13) || CHR(10) ||
'- 1: Tự động khởi tạo service khi mở Hispro' || CHR(13) || CHR(10) ||
'- Giá trị khác: Không khởi tạo service' 
, '');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.OptionMergePrint.Ismerge', null, 'Tùy chọn in phiếu tờ chỉ định, phiếu lĩnh thuốc và các loại phiếu khác có xem - in gộp trên 1 tờ hay không.'|| CHR(13) || CHR(10) ||
'- 1: Xem in gộp trên 1 tờ' || CHR(13) || CHR(10) ||
'- Khác 1: Không gộp.' 
, '');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERE_SERV.OTHER_SOURCE_PAID_SERVICE_OPTION', '1', 'Tùy chọn áp dụng cách tính nguồn chi trả khác đối với các thuốc/dịch vụ có được check "có nguồn chi trả khác" trong danh mục'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Chỉ áp dụng đối với thuốc/dịch vụ có đối tượng thanh toán là BHYT và chỉ trả phần chi phí bệnh nhân đồng chi trả' || CHR(13) || CHR(10) ||
'- 2: Áp dụng đối mọi đối tượng thanh toán và trả toàn bộ chi phí bệnh nhân phải trả ' || CHR(13) || CHR(10) ||
'- 3: Áp dụng đối mọi đối tượng thanh toán và trả toàn bộ chi phí của thuốc/dịch vụ đó ' || CHR(13) || CHR(10) ||
'- Giá trị khác: Không áp dụng.' 
, null);

COMMIT;