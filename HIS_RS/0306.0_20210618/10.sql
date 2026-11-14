UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_SERE_SERV.APPLY_BHYT_EXAM_POLICY_FOR_NON_BHYT_OPTION', DESCRIPTION = 'Cấu hình cho phép áp dụng chính sách tính giá công khám của các đối tượng không phải BHYT tương tự như chính sách tính giá của BHYT hay không.' || CHR(13) || CHR(10) ||
'- 1: Có áp dụng, ngoại trừ chính sách "chỉ tính giá 1 công khám khi BN vào nội trú". Cụ thể:' || CHR(13) || CHR(10) ||
'+ Công khám thứ 2 trở đi, nếu khác chuyên khoa sẽ tính giá 30%, tổng giá tất cả các công khám không vượt quá 2 lần công khám đầu tiên.' || CHR(13) || CHR(10) ||
'+ Công khám thứ 2 nếu cùng chuyên khoa với công khám trước đấy thì sẽ tính 0đ ' || CHR(13) || CHR(10) ||
'+ Nếu cùng ngày, BN đi khám buổi sáng, đến buổi chiều BN cũng đến khám (tạo hồ sơ điều trị khác), thì công khám buổi chiều vẫn được tính là khám lần 2 và tính theo công thức trên. ' || CHR(13) || CHR(10) ||
'+ Công khám cấp cứu, nếu thời gian BN nhập viện quá 4h thì sẽ tính 0đ.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Có áp dụng, bao gồm cả chính sách "chỉ tính giá 1 công khám khi BN vào nội trú"' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- Khác: Không áp dụng ' || CHR(13) || CHR(10) || CHR(13) || CHR(10)
WHERE KEY = 'MOS.HIS_SERE_SERV.IS_APPLY_BHYT_EXAM_POLICY_FOR_NON_BHYT';

COMMIT;