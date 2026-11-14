INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.TrackingPrint.UsedDayCountingOutStockOption','','',
'Tùy chọn có áp dụng hiển thị "Số ngày sử dụng thuốc" trên tờ điều trị (chỉ áp dụng đối với biểu mẫu .repx) với thuốc ngoài kho, tự túc không:' || CHR(13) || CHR(10) || 

'1: có áp dụng.' || CHR(13) || CHR(10) || 

'Khác 1: không áp dụng.');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_EXP_MEST.AUTO_SET_IS_NOT_TAKEN.EXP_MEST_TYPE_CODES','09',
'Cấu hình khai báo các mã loại phiếu xuất xử lý tự động tích "không lấy" theo khoảng thời gian cấu hình trong cấu hình hệ thống HIS.EXP_MEST.IN_PRES.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.' || CHR(13) || CHR(10) || 
'Các mã loại phiếu xuất phân cách nhau bởi dấu phẩy' || CHR(13) || CHR(10) || 
'Chỉ cho phép điền mã các loại'  || CHR(13) || CHR(10) || 
'01: Đơn phòng khám' || CHR(13) || CHR(10) || 
'09: Đơn điều trị' || CHR(13) || CHR(10) || 
'15: Đơn phòng khám tổng hợp' || CHR(13) || CHR(10) ||
'Ví dụ: Để tự động tích không lấy đơn điều trị và đơn phòng khám thì điền giá trị "01,09"');