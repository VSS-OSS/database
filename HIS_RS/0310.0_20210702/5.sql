INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.PHIEU_TRA_DOI_THUOC.COLUMN_SIZE','44','Số thuốc tối đa hiển thị trên biểu mẫu phiếu tra đối thuốc. (tối đa 100)');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.RoundTransactionAmount',null,'Cấu hình có làm tròn tiền trên hóa đơn điện tử hay không' || CHR(13) || CHR(10) ||
'1: Làm tròn phần chi tiết và tổng tiền trên hóa đơn.'  || CHR(13) || CHR(10) ||
'Khác 1: Không làm tròn.');

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình lấy thông tin ở trường NGAY_YL ở XML3 đối với công khám khi xuất XML4210' || CHR(13) || CHR(10) ||
'1: Lấy thời gian chỉ định' || CHR(13) || CHR(10) ||
'2: Lấy theo thời gian bắt đầu xử lý khám' || CHR(13) || CHR(10) ||
'3: Lấy theo thời gian bắt đầu xử lý của tất cả các dịch vụ. Nếu dịch vụ chưa xử lý thì lấy theo thời gian y lệnh. Các dịch vụ '
WHERE 
KEY = 'XML.EXPORT.4210.XML3.NGAY_YL_OPTION';

Commit;