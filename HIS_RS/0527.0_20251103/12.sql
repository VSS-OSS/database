UPDATE HIS_CONFIG
SET DESCRIPTION =
    'Có hiển thị cảnh báo hồ sơ điều trị cũ còn nợ viện phí hay không' || CHR(13) || CHR(10) ||
    '- 1: Hiển thị cảnh báo với tất cả hồ sơ cũ nếu còn nợ viện phí.' || CHR(13) || CHR(10) ||
    '- 2: Hiển thị chặn đối với hồ sơ cũ là BHYT còn nợ viện phí hoặc chưa khóa viện phí, ngoại trừ Khoa cấp cứu (khoa được tích là Cấp cứu).' || CHR(13) || CHR(10) ||
    '- 3: Chặn tiếp đón khám (và không phải là cấp cứu) nếu hồ sơ cũ gần nhất còn nợ viện phí.' || CHR(13) || CHR(10) ||
    '- 4: Cảnh báo hồ sơ bệnh nhân có số tiền phải trả lớn hơn 0 hoặc chưa khóa viện phí.' || CHR(13) || CHR(10) ||
    '- 5: Cảnh báo hồ sơ bệnh nhân có số tiền phải trả lớn hơn 0 hoặc hồ sơ BHYT chưa khóa viện phí.' || CHR(13) || CHR(10) ||
    '- 0 hoặc không khai báo: Không hiển thị cảnh báo.'
WHERE KEY = 'MOS.HIS_TREATMENT.CHECK_PREVIOUS_DEBT_OPTION';
COMMIT;






