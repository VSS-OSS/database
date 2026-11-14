INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_DISPENSE.MEDICINE_IMP_PRICE_OPTION','1','Giá nhập của thuốc thành phẩm được lấy theo '  || CHR(13) || CHR(10) ||
'1-  Lấy giá nhập được khai báo trong loại thuốc thành phẩm '  || CHR(13) || CHR(10) ||
'Khác 1  -  Tính giá nhập của lô thuộc thành phẩm dựa vào tổng giá nhập của chế phẩm','HIS.Desktop.Plugins.DispenseMedicine');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('XML.EXPORT.4210.GIUONG_GHEP_OPTION',null,'Cấu hình hệ thống đối với bệnh nhân có Giường ban ngày (Nhóm 14) nằm ghép thì tính lại thành tiền (THANH_TIEN)'  || CHR(13) || CHR(10) ||
'1: Tính theo công thức THANH_TIEN = SO_LUONG * DON_GIA * TYLE/100'  || CHR(13) || CHR(10) ||
'Khác 1: Tính theo công thứcTHANH_TIEN = SO_LUONG * DON_GIA','HIS.Desktop.Plugins.ExportXmlQD4210');

COMMIT;