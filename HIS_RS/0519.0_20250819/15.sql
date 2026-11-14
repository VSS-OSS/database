INSERT INTO HIS_CONFIG ( CONFIG_CODE, KEY, DESCRIPTION )
    SELECT
        '01185',
        'HIS.Desktop.Plugins.PaymentQrCode.AGRInfo',
        'Khai báo các tham số phục vụ tạo mã QR thanh toán cho ngân hàng Agribank. Theo định dạng sau:' || CHR(13) || CHR(10) ||
        '{"payLoad":"01","methodCode":"12","guid":"A000000727","acquierOrBnb":"970405","merchantOrConsumer":"LPB097","qrType":"QRIBFTTA","ccy":"704","CounttryCode":"VN"}' || CHR(13) || CHR(10) ||
        'Thông tin tài khoản ảo của Agribank được khai báo trong thông tin merchantOrConsumer'
    FROM
        DUAL
    WHERE
        NOT EXISTS ( SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.AGRInfo');
        
COMMIT;