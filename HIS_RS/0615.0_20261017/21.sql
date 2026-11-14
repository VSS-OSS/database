UPDATE HIS_CONFIG SET
description =
  TO_CLOB(NVL(description, ''))
  || CHR(13) || CHR(10) || '2: Tự động sinh số vào viện, nhưng khi xử trí nhập viện vào cùng khoa với phòng khám vẫn phải qua bước Tiếp nhận chuyển khoa.'
  || CHR(13) || CHR(10) || '- Khi xử trí nhập viện (kể cả cùng khoa): tạo bản ghi chờ tiếp nhận, chưa vào khoa, chưa vào buồng, chưa đổi diện điều trị.'
  || CHR(13) || CHR(10) || '- Khi khoa tiếp nhận: thời gian vào khoa, thời gian vào điều trị, buồng, giường lấy theo thông tin tiếp nhận (không lấy thời gian xử trí tại phòng khám). Không bắt nhập số vào viện.'
  || CHR(13) || CHR(10) || '- Thời điểm sinh số vào viện theo cấu hình MOS.HIS_TREATMENT.IN_CODE_GENERATE_OPTION (1: khi tiếp nhận; 2: khi xử trí nhập viện). Hồ sơ đã có số vào viện thì giữ số cũ, trừ khi chọn sinh số vào viện mới.'
WHERE key = 'MOS.HIS_TREATMENT.IS_MANUAL_IN_CODE'
  AND (description IS NULL OR description NOT LIKE '%2: Tự động sinh số vào viện, nhưng khi xử trí nhập viện%');
COMMIT;