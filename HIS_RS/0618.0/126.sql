-- Dong bo tu SVN Database HIS_RS/0619.0_20261121/5.sql (r13176, dieplv1, Nov 21)
UPDATE HIS_CONFIG SET DESCRIPTION =
'Mặc định giường theo lần chỉ định gần nhất trong buồng người bệnh đang nằm, hỏi xác nhận khi chọn giường khác, chặn giường đã đủ số người nằm tối đa.' || CHR(13) || CHR(10) ||
'1 = Bật: tự điền sẵn giường được chỉ định gần nhất trong buồng đang nằm; chọn giường khác thì hỏi xác nhận và ghi nhật ký người xác nhận; chức năng Chỉ định dịch vụ giường chặn giường đã đủ số người nằm tối đa (cột MAX_CAPACITY của bảng HIS_BED, giường chưa khai báo thì không chặn).' || CHR(13) || CHR(10) ||
'2 = Như 1, thêm giữ giường: người bệnh còn nằm buồng, chưa chuyển khoa, chưa ra viện được coi là đang nằm giường được chỉ định gần nhất, kể cả khi chưa kê giường cho ngày tiếp theo; người bệnh khác không kê được vào giường đã đủ người ở mọi chức năng ghi nhận giường; giường chưa khai báo MAX_CAPACITY coi là tối đa 1 người. Giường được nhả khi người bệnh rời buồng, chuyển khoa hoặc kết thúc điều trị.' || CHR(13) || CHR(10) ||
'Khác 1, 2 hoặc để trống = Tắt (mặc định), giữ nguyên hành vi hiện tại.'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.DEFAULT_BED_BY_LAST_ASSIGNED';
COMMIT;
