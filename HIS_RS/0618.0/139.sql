-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/11.sql (r13191, dieplv1, Dec 05)
INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.CheckRequireMachineOption',
       '',
       '',
       'Có kiểm tra dịch vụ bắt buộc có máy cận lâm sàng khi kết thúc điều trị hay không (TN-101, V+ 63007).' || CHR(13) || CHR(10) ||
       'Giá trị 1: Có - hồ sơ còn dịch vụ được tích "Bắt buộc có máy cận lâm sàng" (danh mục dịch vụ kỹ thuật) mà chưa có thông tin máy thực hiện thì không cho kết thúc điều trị, thông báo "Dịch vụ chưa có thông tin máy cận lâm sàng". Áp dụng ở màn Kết thúc điều trị, Xử lý khám (tích Kết thúc điều trị), Kê đơn PK/YHCT kèm kết thúc điều trị.' || CHR(13) || CHR(10) ||
       'Giá trị khác hoặc để trống: Không kiểm tra (mặc định).',
       (SELECT LPAD(TO_CHAR(NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(CONFIG_CODE, '^\d+$'))), 0) + 1), 5, '0') FROM HIS_CONFIG),
       'HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionYHCT',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.CheckRequireMachineOption');
COMMIT;
