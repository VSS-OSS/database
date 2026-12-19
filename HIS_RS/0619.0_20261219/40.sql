-- Viec 57983: BVNTP - cap STT phat thuoc ngay khi luu don ngoai tru (ke don phong kham),
-- thay vi doi den man "Tong hop don va cap so thu tu".
-- Mac dinh 0 = giu nguyen hanh vi hien tai, vien khac khong bi anh huong.
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_EXP_MEST.ISSUE_NUM_ORDER_ON_OUT_PATIENT_PRES',
       '0',
       '0',
       'Cấp số thứ tự phát thuốc (HIS_EXP_MEST.NUM_ORDER) ngay khi lưu đơn ngoại trú, để bác sĩ "Lưu in" là đơn đã có ô STT' || CHR(13) || CHR(10) ||
       '- 1: Lưu đơn phòng khám là cấp số ngay. Một số chung cho cả lượt khám trong ngày, theo khu vực của kho xuất; đơn thứ hai, phòng khám thứ hai của cùng lượt khám nhận cùng số. Sửa đơn giữ nguyên số, xóa đơn không trả số. Phiếu Tổng hợp phòng khám tạo sau dùng lại số đã cấp, không cấp số mới' || CHR(13) || CHR(10) ||
       '- Khác 1 (mặc định): Không cấp lúc lưu đơn; số chỉ được cấp ở màn Tổng hợp đơn và cấp số thứ tự như hiện tại, in ở màn kê đơn thì ô STT để trống',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.AssignPrescriptionPK',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_EXP_MEST.ISSUE_NUM_ORDER_ON_OUT_PATIENT_PRES');
COMMIT;
