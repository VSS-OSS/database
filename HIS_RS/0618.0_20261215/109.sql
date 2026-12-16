-- TN-357: limit one login session per machine for accounts having the configured ACS roles
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, IS_ACTIVE)
SELECT 'HIS.Desktop.SingleSessionPerMachine.RoleCodes',
       '',
       '',
       'Giới hạn mỗi máy chỉ một phiên đăng nhập HIS cho các tài khoản có vai trò được khai (VD: thu ngân phòng TCKT).' || CHR(13) || CHR(10) ||
       '- Giá trị: một hoặc nhiều mã vai trò ACS, cách nhau bởi dấu ; (tính cả vai trò kế thừa). Tài khoản có vai trò này đăng nhập trên máy đang có phiên HIS khác còn hiệu lực (cùng tên máy, kể cả phiên của tài khoản khác hoặc phiên tắt phần mềm mà chưa đăng xuất) thì phần mềm hiện hộp hỏi nêu tài khoản và giờ đăng nhập của các phiên đó: Đồng ý thì thu hồi các phiên đó rồi vào HIS; Không thì ở lại màn đăng nhập, các phiên đó giữ nguyên.' || CHR(13) || CHR(10) ||
       '- Để trống: Không áp dụng, như hiện tại.' || CHR(13) || CHR(10) ||
       'Thêm hoặc bớt người áp dụng: gán hoặc bỏ vai trò cho tài khoản, không cần cài lại máy. Khóa này độc lập với khóa HIS.Desktop.IsUsingSingleSession (01000).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.SingleSessionPerMachine.RoleCodes');
COMMIT;
