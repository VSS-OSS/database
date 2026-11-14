UPDATE HIS_CONFIG
SET DESCRIPTION = '1: Lần khám ngoại trú đầu tiên trong năm sẽ được cấp số vào viện mới. Các lần tái khám ngoại trú trong cùng năm sẽ sử dụng lại số vào viện đó, không tạo mới. (Nếu chọn chương trình thì sẽ dùng số vào viện theo chương trình đó)' || CHR(13) || CHR(10) ||
'2: Lần khám ngoại trú đầu tiên theo chương trình sẽ được cấp số vào viện mới. Các lần tái khám ngoại trú theo chương trình sẽ sử dụng lại số vào viện đó nếu bệnh án chưa đóng (chưa lưu kho), không tạo mới, bất kể năm. Nếu bệnh án đã đóng hoặc bệnh nhân không thuộc chương trình → cấp số mới.' || CHR(13) || CHR(10) ||
'Khác 1 và 2: Mỗi lần khám ngoại trú đều được cấp số vào viện mới.'
WHERE KEY = 'MOS.TREATMENT.USE_OUTPATIENT_IN_CODE_BY_YEAR';
COMMIT;
