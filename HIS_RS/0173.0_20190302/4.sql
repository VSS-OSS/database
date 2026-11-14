INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.IS_USING_APPOINTMENT_SERVICE_IN_KIOSK_RECEPTION', '0', 'Có sử dụng nghiệp vụ "Dịch vụ hẹn khám" khi đăng ký tại cây kiosk hay không?. 1: Có, 0: Không');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.ALLOWED_APPOINTMENT_DAY_BEFORE', '0', 'Số ngày cho phép đi sớm so với ngày hẹn khám (khi đăng ký ở kiosk với trường hợp hẹn khám)');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.ALLOWED_APPOINTMENT_DAY_AFTER', '0', 'Số ngày cho phép đi muộn so với ngày hẹn khám (khi đăng ký ở kiosk với trường hợp hẹn khám)');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.IS_KEEPING_STORE_CODE', '0', 'Cấu hình cho phép giữ "Mã lưu trữ" kể cả trong trường hợp hồ sơ bị loại ra khỏi tủ bệnh án hay không. 1: Có. 0: Không');