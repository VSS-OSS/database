INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.SupplierImpMest.MustEnterReceiver',
       '',
       '0',
       'Màn Nhập phiếu, loại nhập Nhà cung cấp. 1: bắt buộc chọn Người nhận (nhãn chữ đỏ, để trống thì không cho Lưu/Lưu nháp) và không tự điền người đăng nhập vào ô Người nhận, người dùng phải tự chọn. Các loại nhập khác không bắt buộc, vẫn tự điền người đăng nhập như cũ. Phiếu đang sửa giữ nguyên người nhận của phiếu. 0 hoặc để trống: như cũ.',
       '01498',
       'HIS.Desktop.Plugins.ImpMestCreate',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.SupplierImpMest.MustEnterReceiver');
COMMIT;