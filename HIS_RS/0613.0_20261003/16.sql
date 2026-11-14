UPDATE HIS_RS.HIS_CONFIG SET DESCRIPTION =
'- 2: Chỉ chặn hoạt chất tick "Chặn" trong danh mục Hoạt chất. Hoạt chất tick "KS cần phê duyệt" nhưng không tick "Chặn" thì chỉ cảnh báo, vẫn cho duyệt/thực xuất' || CHR(13) || CHR(10) ||
'- 1: Chặn không cho phép duyệt/thực xuất phiếu lĩnh/đơn thuốc nếu phiếu lĩnh/đơn thuốc đó có chứa hoạt chất bắt buộc duyệt trước khi sử dụng mà phiếu yêu cầu sử dụng chưa được duyệt' || CHR(13) || CHR(10) ||
'- 0: Không chặn'
 WHERE KEY = 'MOS.HIS_EXP_MEST.DISALLOW_TO_EXPORT_UNAPPROVED_USING_REQUEST';
 COMMIT;