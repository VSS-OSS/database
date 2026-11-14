UPDATE HIS_CONFIG SET DESCRIPTION = DESCRIPTION || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'Lưu ý: Cấu hình này sẽ tách đơn bác sỹ kê thành các đơn với mã khác nhau (trong trường hợp cấu hình tự động tạo phiếu xuất bán khi kê ngoài kho thì phiếu xuất bán được tạo ra cũng tự động tách thành nhiều phiếu với mã khác nhau). Nếu chỉ có nhu cần in tách (chứ không tách mã) thì sử dụng key cấu hình tài khoản CONFIG_KEY__CHE_DO_IN_TACH_DON_THUOC'
WHERE KEY = 'MOS.HIS_SERVICE_REQ.SPLIT_PRES_BY_GROUP_OPTION';

commit;