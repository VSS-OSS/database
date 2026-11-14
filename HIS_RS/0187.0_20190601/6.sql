WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_PACKAGE.PACKAGE_CODE.DE', '', 'Mã gói của gói dịch vụ đẻ. BN có chỉ định dv đẻ (gọi là Đ). Có chỉ định dịch vụ khác (gọi là X). Khi đó, X được tính vào gói Đ khi thỏa mãn: Khoa chỉ định X là chính là khoa chỉ định Đ hoặc là khoa xử lý Đ');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_PACKAGE.PACKAGE_CODE.PTTM', '', 'BN có chỉ định dv phẫu thuật thẩm mỹ (gọi là P). Sau đó, nếu chỉ định dv khác (gọi là X). Khi đó, X được tính vào gói P khi thỏa mãn: Khoa chỉ định X chính là khoa chỉ định P và Thời gian y lệnh của X ko vượt quá 24h tính từ lúc thời gian bắt đầu của P');