INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.QD_130_BYT.XML1.CARD_INFO_WARNING',
       '',
       '',
       'Cảnh báo hồ sơ thiếu/sai thông tin thẻ, thông tin hồ sơ chính của XML1 (SO_CCCD, NGAY_SINH, MA_THE_BHYT, MA_DKBD, GT_THE_TU, GT_THE_DEN) ở màn Xuất XML 130. Chỉ kiểm hồ sơ BHYT.' || CHR(13) || CHR(10) ||
       '- 1: Hiện cột "Cảnh báo thẻ, hồ sơ" trên lưới; trước khi xuất/gửi XML 130, XML 3176, XML thông tuyến, xuất gộp, XML hồ sơ đủ 48 giờ và trước khi xuất lại file check-in thì hỏi xác nhận kèm danh sách hồ sơ cần sửa. Cảnh báo: chọn Có thì vẫn xuất/gửi như cũ. Cảnh báo khi: trống CCCD (trừ BN tích "Không CCCD"), CCCD toàn chữ số mà không phải 12 số (hoặc 9 số CMND) hoặc có dấu cách/ký tự lạ; thiếu ngày sinh; hồ sơ BHYT không có thẻ, mã thẻ không dài 15 hoặc 17 ký tự; mã nơi ĐKBĐ trống hoặc không dài 5 ký tự; thiếu ngày thẻ có giá trị từ/đến.' || CHR(13) || CHR(10) ||
       '- 2: Chặn. Cột và điều kiện như giá trị 1 nhưng không hỏi: còn hồ sơ thiếu/sai thì báo không cho xuất/gửi và mở danh sách hồ sơ cần sửa. Chỉ chặn thao tác bằng tay trên màn hình; gửi tự động và file check-in do máy chủ tự gửi vẫn gửi.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2 hoặc để trống: Như hiện tại - không có cột, không kiểm.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.ExportXmlQD130',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML1.CARD_INFO_WARNING');
COMMIT;