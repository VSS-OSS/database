UPDATE HIS_CONFIG
SET DEFAULT_VALUE = '',
    DESCRIPTION =
        'Cấu hình sinh mã lưu trữ bảng kê' || CHR(13) || CHR(10) ||
        '1: Mã có dạng XXXXX. Sinh số theo từng ngày và diện điều trị, Nội trú 1 dãy, không phải nội trú 1 dãy' || CHR(13) || CHR(10) ||
        '2: Mã có dạng <tài khoản>/<năm lưu trữ>/<X> với X là số tăng dần theo năm' || CHR(13) || CHR(10) ||
        '3: Mã có dạng <tài khoản lưu trữ>/<ngày tháng năm lưu trữ>/<X> với X là số tăng dần theo ngày lưu trữ',
    CONFIG_CODE = '01104',
    MODULE_LINKS = ''
WHERE KEY = 'MOS.HIS_TREATMENT.STORE_BORDEREAU_CODE_OPTION';
COMMIT;