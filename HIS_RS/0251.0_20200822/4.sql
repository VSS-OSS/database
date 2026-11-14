WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignPrescription.SplitOffset', '0', 'HIS.Desktop.Plugins.AssignPrescriptionPK');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình để cho phép tách phần bù thêm (phần làm tròn lên trong trường hợp thuốc/vật tư không cho phép kê lẻ) khi kê đơn điều trị hay không.' || CHR(13) || CHR(10) ||
'- 1: Sẽ tách phần bù. Phần bù thêm này sẽ mặc định được thanh toán dưới dạng "Viện phí" và không xuất hiện trong Tờ điều trị, XML '  || CHR(13) || CHR(10) ||
'- Khác 1: Không tách'
WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.SplitOffset';

COMMIT;