--Viec 58903: cap nhat mo ta khoa cau hinh MOS.HIS_TREATMENT.FINISH.MUST_CONFIRM_WHEN_UNFINISH
--Chi sua DESCRIPTION, khong sua VALUE. Chay lai nhieu lan khong loi.
UPDATE HIS_CONFIG
SET DESCRIPTION = '1: Cần Dược xác nhận khi mở lại hồ sơ khám có đơn kho ngoại trú đã tổng hợp phòng khám. Hồ sơ có đơn nhà thuốc hoặc đơn mua ngoài thì phòng khám tự mở lại được; khi đó đơn kho ngoại trú đã tổng hợp vẫn không sửa, xóa được cho tới khi Dược xác nhận. Hồ sơ chỉ có đơn tổng hợp ở kho nhà thuốc cũng tự mở lại được.' || CHR(13) || CHR(10) ||
                  'Khác 1: không kiểm soát.'
WHERE KEY = 'MOS.HIS_TREATMENT.FINISH.MUST_CONFIRM_WHEN_UNFINISH';
COMMIT;
