UPDATE HIS_CONFIG
SET DESCRIPTION =
    'Cấu hình phương án tách tiền vào hóa đơn/biên lai khi thanh toán theo mô hình từng bệnh viện.' || CHR(13) || CHR(10) ||

    '1: CtoTW — Tính theo mô hình Bệnh viện Cần Thơ.' || CHR(13) || CHR(10) ||
    '- BN dịch vụ, bao gồm cả trường hợp đối tượng phụ thu là dịch vụ: toàn bộ vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- Dịch vụ loại khám, BN BHYT, giá BN vượt giá BHYT: phần BHYT vào biên lai, phần vượt vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- Dịch vụ loại giường, BN BHYT, giá BN vượt giá BHYT: toàn bộ vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- Các trường hợp còn lại: toàn bộ vào biên lai; nếu giá BN vượt giá BHYT thì tách phần BHYT chi trả và phần BN tự trả.' || CHR(13) || CHR(10) ||

    '2: Hcm115 — Tính theo mô hình Bệnh viện 115 HCM.' || CHR(13) || CHR(10) ||
    '- BN BHYT hoặc viện phí, không có đối tượng phụ thu: toàn bộ vào biên lai.' || CHR(13) || CHR(10) ||
    '- BN thuộc nhóm không phải hóa đơn dịch vụ, không có đối tượng phụ thu: toàn bộ vào biên lai.' || CHR(13) || CHR(10) ||
    '- BN không thuộc các nhóm trên: toàn bộ vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- BN có đối tượng phụ thu: so sánh giá BN với giá trần; nếu vượt giá trần thì phần trong trần vào biên lai, phần vượt vào hóa đơn; nếu không vượt thì toàn bộ vào biên lai.' || CHR(13) || CHR(10) ||

    '3: QbhCuba — Tính theo mô hình Bệnh viện Cuba Quảng Bình.' || CHR(13) || CHR(10) ||
    '- BN không phải BHYT và không phải viện phí: toàn bộ vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- BN viện phí, không có đối tượng phụ thu: toàn bộ vào biên lai.' || CHR(13) || CHR(10) ||
    '- BN viện phí, có đối tượng phụ thu: so sánh giá BN với giá trần; nếu vượt giá trần thì phần trong trần vào biên lai, phần vượt vào hóa đơn; nếu không vượt thì toàn bộ vào biên lai.' || CHR(13) || CHR(10) ||
    '- BN BHYT, có đối tượng phụ thu hoặc dịch vụ loại giường/khám: so sánh giá BN với giá BHYT, phần vượt vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- BN BHYT còn lại: toàn bộ vào biên lai.' || CHR(13) || CHR(10) ||

    '4: NTP — Tính theo mô hình Bệnh viện Nguyễn Tri Phương.' || CHR(13) || CHR(10) ||
    '- BN có đối tượng phụ thu hoặc loại BN là dịch vụ: toàn bộ vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- Dịch vụ loại khám, BN BHYT, giá BN vượt giá BHYT: phần BHYT chi trả vào biên lai, phần vượt vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- Dịch vụ loại giường, BN BHYT, giá BN vượt giá BHYT: toàn bộ vào hóa đơn.' || CHR(13) || CHR(10) ||
    '- Các trường hợp còn lại: toàn bộ vào biên lai; nếu giá BN vượt giá BHYT thì tách phần BHYT chi trả và phần BN tự trả.'
WHERE KEY = 'MOS.HIS_TRANSACTION.BILL_TWO_BOOK.OPTION';

COMMIT