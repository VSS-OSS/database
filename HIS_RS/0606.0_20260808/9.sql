INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.QD_130_BYT.DIEU_CHINH_09BH.CONNECTION_INFO',
    '',
    'Cấu hình thông tin kết nối cổng giám định BHYT để gửi hồ sơ điều chỉnh mẫu 09/BH (loại hồ sơ 73), khai báo riêng theo từng chi nhánh qua cột BRANCH_ID.' || CHR(13) || CHR(10) ||
    'Giá trị khai báo có dạng <Địa chỉ cổng>|<Tài khoản CSKCB>|<Mật khẩu>|<Mã tỉnh>' || CHR(13) || CHR(10) ||
    '- Phần 1, 2, 3 bắt buộc; phần 4 (Mã tỉnh) tùy chọn.' || CHR(13) || CHR(10) ||
    '- Địa chỉ cổng: chỉ khai tên miền gốc, KHÔNG kèm /api/..., chương trình tự nối api/token/take và api/HSDCTT12/GuiHoSoDieuChinh09BH.' || CHR(13) || CHR(10) ||
    '- Tài khoản: tài khoản CSKCB do BHXH cấp, kết thúc bằng BV.' || CHR(13) || CHR(10) ||
    '- Mật khẩu: không được chứa ký tự |' || CHR(13) || CHR(10) ||
    '- Mã tỉnh: mã tỉnh/thành phố của CSKCB; để trống thì lấy 2 ký tự đầu của mã cơ sở KCB (HIS_BRANCH.HEIN_MEDI_ORG_CODE).' || CHR(13) || CHR(10) ||
    '- Mã cơ sở KCB KHÔNG khai ở key này, lấy theo chi nhánh đang làm việc.' || CHR(13) || CHR(10) ||
    '- Để trống/không khai key: dùng lại 3 phần đầu của cấu hình HIS.QD_130_BYT.CONNECTION_INFO.' || CHR(13) || CHR(10) ||
    'Ví dụ: https://daotaogdbhyt.baohiemxahoi.gov.vn|01234BV|Abc@12345|01',
    '01360',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.QD_130_BYT.DIEU_CHINH_09BH.CONNECTION_INFO'
);
COMMIT;