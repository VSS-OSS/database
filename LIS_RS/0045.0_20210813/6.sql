INSERT INTO LIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('LIS.LIS_SAMPLE.IS_GENERATE_TREATMENT_CODE', '0', 'Cấu hình tự động sinh mã điều trị khi mẫu bệnh phẩm có thông tin bệnh nhân hay không' || CHR(13) || CHR(10) ||
'- 1: Tự động sinh mã điều trị nếu mẫu bệnh phẩm có thông tin bệnh nhân' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động sinh mã');

INSERT INTO LIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('LIS.LIS_SAMPLE.IS_GENERATE_PATIENT_CODE', '0', 'Cấu hình tự động sinh mã bệnh nhân khi mẫu bệnh phẩm có thông tin bệnh nhân hay không' || CHR(13) || CHR(10) ||
'- 1: Tự động sinh mã bệnh nhân nếu mẫu bệnh phẩm có thông tin bệnh nhân' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động sinh mã');


INSERT INTO LIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('LIS.LIS_SAMPLE.IS_EMR_TREATMENT_INTEGRATING', '0', 'Cấu hình có tích hợp tạo hồ sơ EMR tương ứng với mẫu bệnh phẩm hay không' || CHR(13) || CHR(10) ||
'- 1: Tự động tạo hồ sơ EMR khi mẫu bệnh phẩm có thông tin bệnh nhân, mã điều trị' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động tạo hồ sơ EMR');

INSERT INTO LIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('LIS.DWH.SYNC_DAY_NUMBER', '2', 'Cấu hình khoảng ngày cho phép lấy dữ liệu để gửi sang Datawarehouse' || CHR(13) || CHR(10) ||
'Vd: Nếu điền giá trị là 2 thì chỉ lấy các mẫu bệnh phẩm có thời gian duyệt >= Thời gian hiện tại - 2');

INSERT INTO LIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('LIS.DWH.SYNC_URL', 'http://dwh-dev2.vietsens.vn/Api/ImportKetQuaXetNghiem', 'Cấu hình địa chỉ hệ thống Datawarehouse nhằm cho phép đồng bộ dữ liệu');

INSERT INTO LIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
VALUES ('LIS.DWH.IS_SYNC', '0', 'Cấu hình có thực hiện đồng bộ dữ liệu sang Datawarehouse hay không' || CHR(13) || CHR(10) ||
'- 1: Có đồng bộ dữ liệu sang hệ thống Datawarehouse' || CHR(13) || CHR(10) ||
'- Khác 1: Không đồng bộ dữ liệu sang Datawarehouse');

COMMIT;