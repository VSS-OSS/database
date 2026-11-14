UPDATE HIS_CONFIG
   SET DESCRIPTION =
       'Cấu hình tài khoản có chứng chỉ hành nghề lấy lên XML4 MA_BS_DOC_KQ'
        || CHR(13) || CHR(10) || '1: Tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME)'
        || CHR(13) || CHR(10) || '2: Với xét nghiệm: Tài khoản trả kết quả (SUBCLINICAL_RESULT_LOGINNAME), Tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME). Với y lệnh khác xét nghiệm thì lấy Tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME)'
        || CHR(13) || CHR(10) || 'Khác 1, 2: Tài khoản trả kết quả (SUBCLINICAL_RESULT_LOGINNAME), nếu không có lấy thông tin tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME)'
        || CHR(13) || CHR(10) || 'Xử lý cắt chuỗi giá trị theo dấu chấm phẩy (;). Duyệt tài khoản từ trái qua phải để kiểm tra thông tin tài khoản nhân viên (HIS_EMPLOYEE)'
 WHERE KEY = 'HIS.QD_130_BYT.XML4.MA_BS_DOC_KQ_OPTION';
COMMIT;