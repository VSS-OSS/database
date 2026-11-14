UPDATE HIS_CONFIG
SET DESCRIPTION =
'Cấu hình cho phép mở nhiều hồ sơ điều trị của cùng 1 bệnh nhân hay không.' || CHR(13) || CHR(10) ||
'- 0: Không cho phép.' || CHR(13) || CHR(10) ||
'- 1: Cho phép.' || CHR(13) || CHR(10) ||
'- 2: Chỉ cho phép nếu hồ sơ đang mở thuộc chi nhánh khác.' || CHR(13) || CHR(10) ||
'- 3: Không giới hạn với hồ sơ không phải BHYT. Bệnh nhân BHYT còn đợt điều trị nội trú/ban ngày chưa kết thúc điều trị thì không cho phép tiếp đón. Bệnh nhân BHYT còn đợt điều trị ngoại trú chưa kết thúc điều trị  thì không được phép nhập viện chỉ được đi "Khám". (ngoại trừ trường hợp "Cấp cứu" và ngoại trừ hồ sơ cũ là "Cấp cứu).' || CHR(13) || CHR(10) ||
'- 4: Không giới hạn với hồ sơ không phải BHYT. Bệnh nhân BHYT còn đợt điều trị ngoại trú/nội trú chưa kết thúc điều trị thì không được phép chuyển viện/ nhập viện kể cả trường hợp "cấp cứu", được phép đi "Khám".' || CHR(13) || CHR(10) ||
'- 5: Không giới hạn với hồ sơ không phải BHYT. Bệnh nhân BHYT còn đợt điều trị nội trú/Ban ngày/Ngoại trú chưa kết thúc điều trị thì không cho phép tiếp đón (ngoại trừ trường hợp "Cấp cứu").' || CHR(13) || CHR(10) ||
'- 6 : Bệnh nhân còn đợt điều trị nội trú/(khám có tích cấp cứu) chưa kết thúc điều trị thì chặn không cho phép tiếp đón. Bệnh nhân còn đợt điều trị ngoại trú/điều trị ban ngày/(khám không tích cấp cứu) chưa kết thúc điều trị thì hiển thị cảnh báo ' || CHR(13) || CHR(10) ||
'- 7: Không giới hạn với hồ sơ không phải BHYT. Bệnh nhân BHYT còn đợt điều trị nội trú/ban ngày chưa kết thúc điều trị thì không cho phép tiếp đón. Bệnh nhân BHYT còn đợt điều trị ngoại trú chưa kết thúc điều trị  thì không được phép nhập viện chỉ được đi "Khám". (ngoại trừ trường hợp "Cấp cứu" và hồ sơ cũ là "Cấp cứu sẽ chặn )' || CHR(13) || CHR(10) ||
'- Khác: Không chặn.'
WHERE KEY = 'MOS.TREATMENT.ALLOW_MANY_TREATMENT_OPENING_OPTION';
COMMIT;