UPDATE HIS_CONFIG SET DESCRIPTION= 'Cấu hình ẩn hiện thông tin trần đối với stent'|| CHR(13) || CHR(10) || 
'Giá trị 1: Nếu stent thứ 2 (trong gói vật tư y tế) có thông tin giá trần BHYT chi trả >= giá gốc/2 (HEIN_LIMIT_PRICE >= PRIMARY_PRICE/2) thì trường T_TRANTT để trống. Ngược lại, T_TRANTT lấy theo giá trần BHYT chi trả (HEIN_LIMIT_PRICE).'|| CHR(13) || CHR(10) ||
'Giá trị 2: Nếu Stent không có thông tin trần BHYT chi trả (HEIN_LIMIT_PRICE = null) thì stent 1 hiển thị trần BHYT thiết lập(CONFIG_HEIN_LIMIT_PRICE); stent 2 hiển thị trần BHYT = 1/2 đơn giá xml; stent 3 trở đi không truyền thông tin trần BHYT'|| CHR(13) || CHR(10) ||
'Giá trị 0: Dữ liệu T_TRANTT luôn lấy theo số tiền trần BHYT chi trả (HEIN_LIMIT_PRICE)'
WHERE KEY = 'XML.EXPORT.4210.MATERIAL_STENT2_LIMIT_OPTION';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.MedicineSaleBill.VatOption',null,'Cấu hình lưu thông tin VAT tại chi tiết thanh toán.'  || CHR(13) || CHR(10) ||
'1: Lưu thông tin VAT xuất '  || CHR(13) || CHR(10) ||
'2: Không lưu thông tin VAT '  || CHR(13) || CHR(10) ||
'Khác 1,2: Lưu thông tin VAT nhập','HIS.Desktop.Plugins.MedicineSaleBill');

COMMIT;