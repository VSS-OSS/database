INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_ANTICIPATE.SUPPLY.MEDI_STOCK_CODES', '',
'Mã các kho chẵn đi theo quy trình cung ứng hàng hóa (lập dự trù kinh phí, duyệt, đặt hàng theo nhà cung cấp, đối chiếu khi nhập). Nhiều kho cách nhau bởi dấu phẩy.' || CHR(13) || CHR(10) ||
'- Có giá trị: hiện các màn Danh sách dự trù cung ứng, Lập dự trù cung ứng, Lập đơn đặt hàng, Danh sách đơn đặt hàng cho các kho này; màn Nhập thuốc vật tư hiện ô "Đơn đặt hàng" khi kho nhập thuộc danh sách và loại nhập là nhập từ nhà cung cấp.' || CHR(13) || CHR(10) ||
'- Để trống: tắt toàn bộ tính năng cung ứng.', '01492',
'HIS.Desktop.Plugins.SupplyAnticipateList,HIS.Desktop.Plugins.SupplyAnticipateCreate,HIS.Desktop.Plugins.SupplyOrderCreate,HIS.Desktop.Plugins.SupplyOrderList,HIS.Desktop.Plugins.ImpMestCreate'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_ANTICIPATE.SUPPLY.MEDI_STOCK_CODES');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_ANTICIPATE.SUPPLY.PHARMACY_CONFIRM_MEDI_STOCK_CODES', '',
'Mã các kho mà phiếu dự trù cung ứng phải qua bước Dược xác nhận trước khi kế toán duyệt (ví dụ kho hóa chất xét nghiệm). Nhiều kho cách nhau bởi dấu phẩy, phải là tập con của khóa MOS.HIS_ANTICIPATE.SUPPLY.MEDI_STOCK_CODES.' || CHR(13) || CHR(10) ||
'- Để trống: mọi phiếu dự trù cung ứng gửi thẳng kế toán duyệt.', '01493',
'HIS.Desktop.Plugins.SupplyAnticipateList,HIS.Desktop.Plugins.SupplyAnticipateCreate'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_ANTICIPATE.SUPPLY.PHARMACY_CONFIRM_MEDI_STOCK_CODES');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_ANTICIPATE.SUPPLY.ODD_MEDI_STOCK_CODES', '',
'Mã các kho lẻ (kho cấp phát nội trú, ngoại trú) dùng cho số xuất tham khảo 3 tháng và cộng vào tồn tham khảo ở màn Lập dự trù cung ứng. Nhiều kho cách nhau bởi dấu phẩy. Khác cờ "Kho lẻ" trong danh mục kho.' || CHR(13) || CHR(10) ||
'- Để trống: số xuất tham khảo bằng 0, tồn tham khảo chỉ tính các kho chẵn đi theo quy trình cung ứng.', '01494',
'HIS.Desktop.Plugins.SupplyAnticipateCreate'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_ANTICIPATE.SUPPLY.ODD_MEDI_STOCK_CODES');

COMMIT;
